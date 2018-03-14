From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Wed, 14 Mar 2018 02:09:28 +0000
Message-ID: <36881.c372880874@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372880874
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra In all honesty, I imagine that the current (before this PR) state of `libpulse` on non-NixOS is pretty flaky anyway. I mean, you have to coordinate major PA versions for it to work, and they do change pretty frequently (twice a year or so).

@ all

But assuming we want to fix all of this, I've been thinking about it, and I have a question and a possible solution to any answer to that question. Can please someone walk me how you imagine `libGL` and `libpulse` (vnd or not) on non-NixOS _should_ work?

Let's say a user runs Debian and installed some SDL2 game and some system tool via nix.

Where `libGL` and `libpulse` should come from for the game?

- Debian's `/usr/lib`?
- ~/.nix-profile?
- Some other special place?

In what order? (If they are present in several of the aforementioned places.)

When user does `sudo thesystemtool` where those libraries should be loaded from now? (And should we even care about such a use case? I mean, special treatment for `sudo`. Eww.)

When `thesystemtool` is a setuid binary?

Now, to the solution.

I propose we implement `NIX_LD_LATE_RPATH` env var for ld-linux that is to be used for loading libs when all the other possible load paths are exhausted and which is ignored when ld runs in secure execution mode (setuid). This is similar to `NIX_LD_LIBRARY_PATH` of #31263, but

- it is not a security hole for setuid binaries,
- it can't be used for lib overrides,
- hence, it doesn't introduce another place to f*ck things up because you, as an app developer, get no real benefits by overriding it (as literally anything else wins over such an override).

What this solves:

- For Steam (the original motivation of #31263) you can create FHS chroot with /usr/lib with libGL and other stuff you need and set `NIX_LD_LATE_RPATH=/usr/lib` and it should, probably, work (I'm not sure about how Steam works in detail.)
- For this issue+FHS you can do the same.
- For this issue+non-NixOS users you can wrap all files in `~/.nix-profile/bin` with `NIX_LD_LATE_RPATH=/nix/store/somewhere-special-where-libgl-and-libpulseaudio-live exec .this-bin-wrapped "$@"` or just set `NIX_LD_LATE_RPATH` in `~/.bash_profile` or something.

Pros:

- Not a security hole.
- Steam games would probably work.
- FHS chroots look and feel more like real FHS chroots.
- This can be merged.

Cons:

- Somewhat ugly.

Does this sound ok? Patching ld-linux seems to be easy enough.

From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: init at 0.1.1
Date: Fri, 20 Oct 2017 17:00:13 +0000
Message-ID: <30598.c338264189@nixpkgs.nixlore.dev>
In-Reply-To: <30598@nixpkgs.nixlore.dev>
References: <30598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30598#issuecomment-338264189
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM!

When trying to build [Tetris](https://github.com/andrewrk/tetris) it's not obvious how to tell zig where to find libraries and such.

Would it make sense / be reasonable to (only in Nix-built zig, perhaps) patch Zig to understand NIX_CFLAGS_COMPILE and similar?

(I see it takes clang-like arguments such as `-isystem` and `-dirafter`, maybe a wrapper like cc-wrapper would be better?)

Just a thought and is less about packaging Zig (this PR) and more about packaging things written in Zig :).

EDIT:
After poking at this some more

a) Wrapper might be difficult for projects with build.zig; we could 'wrap' `zig build-exe` but I'm not sure to what end

b) Adding appropriate `-isystem`, `-L`, and `--library` for tetris dependencies.... I'm able to build and run it?! :grin:

EDIT2:
@andrewrk helped me on IRC and turns out things already magically work with `zig build`!!
For example, [this](https://clbin.com/PSUZc) dummy Nix expression (save as `shell.nix`) makes tetris work out-of-the-box after nix-shell'ing.  Glorious!

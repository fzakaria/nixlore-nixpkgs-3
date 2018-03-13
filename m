From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Tue, 13 Mar 2018 15:28:58 +0000
Message-ID: <36881.c372706301@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372706301
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * @oxij Do I understand correctly the usual behavior of software you've tested was to fall back to ALSA when PulseAudio is not available?

Yes. All software I tested does this. Some (e.g. cmus) then caches the result and doesn't retry the second time you start it. But it's not a problem, since this doesn't break anything for such use case too.

> Does it try to start it by itself if not started when using `libpulseaudio`?

Yes, unless the app specifically says "don't try to start it" to the lib.

> If not then PulseAudio's code isn't actually used much by applications when the daemon is not started and so the main benefits are closure size and sanity checks for applications, which I'm not sure worth `LD_LIBRARY_PATH` (see below);

Also, that's not the only thing it does. See https://github.com/oxij/libcardiacarrest/blob/master/README.org. I seriously doubt you would still use PA after reading its sources.

> * The PR itself won't work with multilib applications (easily fixed).

Do you mean I need to put `/lib32` in there somewhere?

> This would also break FHS environments because they don't inherit host's `LD_LIBRARY_PATH` (for a good reason -- filesystem hierarchy is totally different, it's dangerous to do).

For them you can simply shove libs to where they belong in FHS environments.

> Finally (and most seriously, I'm not sure we can fix that at all for this PR) this would break PulseAudio for non-NixOS (just Nix) use cases.

Well, not exactly. It does need some env hackery, though. Correct.

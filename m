From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Request For Testing] pkgs: libpulseaudio -> libcardiacarrest; nixos: override when running PA daemon
Date: Wed, 14 Mar 2018 02:56:54 +0000
Message-ID: <36881.c372888403@nixpkgs.nixlore.dev>
In-Reply-To: <36881@nixpkgs.nixlore.dev>
References: <36881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36881#issuecomment-372888403
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko Sound daemons and "directly consuming APIs of the underlying platform" are completely separate issues. The first is a process, the second is an API.

In your own example, you won't be able to implement PA client in pure Python or LISP because PA is very far from being anything like 9P (of Plan9) or OSS, you'd need at least some FFI library for it (because just look at the actual PA API). And, I argue, `libpulse` is the worst possible such library. Literally anything else (be it `libao` or `openal`) is better (smaller, saner API, better code quality). They also work on anything, including Windows. And don't need a sound daemon for it.

OpenBSD ships with `sndiod` because they don't have a library that can do `dmix`. (Also, I would think, because they have a different security model for `sndio` as compared to `/dev/dsp` of ALSA). In Linux terms `sndiod` is, basically, `jackd` (v1, not v2). Even the list of features is pretty much the same.

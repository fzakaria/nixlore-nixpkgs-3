From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compiling native gcc for AArch64 fails with "unable to emulate HF" error
Date: Thu, 22 Feb 2018 04:00:55 +0000
Message-ID: <35106.c367560506@nixpkgs.nixlore.dev>
In-Reply-To: <35106@nixpkgs.nixlore.dev>
References: <35106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35106#issuecomment-367560506
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can cross compile GCC 7 (host=armv7l/aarch64, target=armv7l/aarch64), but cc-wrapper fails because it tries to run host's mkdir:
```
/nix/store/0yp2vyfsq689srdv50rrmxzd5ls664vs-stdenv/setup: line 1224: /nix/store/4q13vcbmrakpsmq45c31jl4kqfk6n55m-coreutils-8.29-arm-unknown-linux-gnueabihf/bin/mkdir: cannot execute binary file: Exec format error
```

On the other hand, cross-compiling GCC 6 no longer works, probably because of a similar problem with a major version mismatch. It fails because some warnings (possibly new in GCC 7) are treated as errors.

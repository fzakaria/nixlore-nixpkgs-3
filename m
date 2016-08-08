From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build system with `boot.plymouth.enable = true`
Date: Mon, 08 Aug 2016 14:27:13 +0000
Message-ID: <17513.c238254527@nixpkgs.nixlore.dev>
In-Reply-To: <17513@nixpkgs.nixlore.dev>
References: <17513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17513#issuecomment-238254527
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the error from the last iteration of [this loop](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/stage-1.nix#L85) with `set -x`:

```
++ LINK=libpthread-2.23.so
++ '[' LINK:0:1 '!=' / ']'
+++ dirname /nix/store/98s2znxww6x7h2ch7cj1w5givahxmdna-glibc-2.23/lib/libpthread.so.0
++ LINK=/nix/store/98s2znxww6x7h2ch7cj1w5givahxmdna-glibc-2.23/lib/libpthread-2.23.so
++ LIB=/nix/store/98s2znxww6x7h2ch7cj1w5givahxmdna-glibc-2.23/lib/libpthread-2.23.so
+++ basename /nix/store/98s2znxww6x7h2ch7cj1w5givahxmdna-glibc-2.23/lib/libpthread-2.23.so
++ '[' '!' -f /nix/store/prfgx4c19m2j30cszr5cl1z9m3jz9kf5-extra-utils/lib/libpthread-2.23.so ']'
+++ readlink /nix/store/98s2znxww6x7h2ch7cj1w5givahxmdna-glibc-2.23/lib/libpthread-2.23.so
++ '[' '' '!=' '' ']'
++ read BIN
+ exitHandler
+ exitCode=1
```

It looks to me like the call to `find` is failing which causes `read BIN` to fail because of `set +o pipefail`.

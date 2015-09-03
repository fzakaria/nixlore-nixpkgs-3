From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "mass-replace deprecated usage of find -perm (Fixes #9044)"
Date: Thu, 03 Sep 2015 06:25:51 +0000
Message-ID: <9603.c137347621@nixpkgs.nixlore.dev>
In-Reply-To: <9603@nixpkgs.nixlore.dev>
References: <9603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9603#issuecomment-137347621
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How do I work around this right now? I can't compile anything depending on `zlib` on Darwin at the moment.

``` sh
...
strip: can't process non-object and non-archive file: /nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8/lib/pkgconfig/zlib.pc
patching script interpreter paths in /nix/store/ry1xfxg5rm02caqzszjidqrgvzhp75hg-zlib-1.2.8
find: -perm: /0100: illegal mode string
builder for ‘/nix/store/ydby11y8c66mip7c0hrwba1piipl2r91-zlib-1.2.8.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/h0prdxs8k2irmjbf0cxg4bv1sgcp65x7-curl-7.43.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/59sdl75fbpa0lr14k9zkyd810rgc6viv-sed-4.2.2.tar.bz2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/y4753yvsd0ya2b6wy0g5k3wn4lwfs533-xz-5.2.1.tar.bz2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/plsbi4kds37f6gn48gvnx5p6ick8izik-gnused-4.2.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/4riavg2sz9yvvbvwm80bjfd5kaqaznmh-xz-5.2.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/46lrmvbirqjl5gb869sphvj6whmylfn6-stdenv-darwin-boot-2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/vnpirirkrc4958nhz1bsrwa5zzq536l4-bash-4.3-p39.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/vnpirirkrc4958nhz1bsrwa5zzq536l4-bash-4.3-p39.drv’ failed
/Users/uri/.nix-profile/bin/nix-shell: failed to build all dependencies
```

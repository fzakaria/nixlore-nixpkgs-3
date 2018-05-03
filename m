From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Make "localizations" sane again
Date: Thu, 03 May 2018 06:30:47 +0000
Message-ID: <37012.rc185705470@nixpkgs.nixlore.dev>
In-Reply-To: <37012.rc185701414@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev> <37012.rc185701414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012#discussion_r185705470
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiconv/setup-hook.sh b/pkgs/development/libraries/libiconv/setup-hook.sh
> @@ -0,0 +1,7 @@
> +# libiconv must be listed in load flags on non-Glibc
> +# it doesn't hurt to have it in Glibc either though
> +iconvLdflags() {
> +    export NIX_LDFLAGS="$NIX_LDFLAGS -liconv"

Right, multiple `-l` flags are usually no issues, and might even be preferable with cyclic dependencies.

I was just confused as it ended up four times in my ghc derivation. And I got four error messages. At first I though it would have to be in four different places.

```
env-vars
43:declare -x NIX_TARGET_LDFLAGS=" -L/nix/store/0pnvlr2ghaigvlwn2zg4nialw3sx5xmn-libiconv-1.15-x86_64-pc-mingw32/lib -liconv -liconv -L/nix/store/0pnvlr2ghaigvlwn2zg4nialw3sx5xmn-libiconv-1.15-x86_64-pc-mingw32/lib -liconv -liconv"

ghc-d0d02e2/libffi/build/x86_64-pc-mingw32/libtool
11829:postdeps="-liconv -liconv -liconv -liconv -lmingw32 -lgcc_s -lgcc -lmoldname -lmingwex -lmsvcrt -ladvapi32 -lshell32 -luser32 -lkernel32 -lmingw32 -lgcc_s -lgcc -lmoldname -lmingwex -lmsvcrt"
```

From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: use cmake for building.
Date: Wed, 09 Oct 2019 20:08:53 +0000
Message-ID: <70851.rc333208767@nixpkgs.nixlore.dev>
In-Reply-To: <70851.patch.4b4b7fdb4c22@nixpkgs.nixlore.dev>
References: <70851@nixpkgs.nixlore.dev> <70851.patch.4b4b7fdb4c22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70851#discussion_r333208767
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ispc/default.nix b/pkgs/development/compilers/ispc/default.nix
> @@ -42,25 +40,26 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p $out/bin
> -    cp ispc $out/bin
> +    cp bin/ispc $out/bin

this is making it fail for me
```
  cp: cannot stat 'bin/ispc': No such file or directory
cannot build derivation '/nix/store/02npn6n2amdq38j9ngfm1363n26kz2g0-embree-2.17.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pcgvbqi8bkv7dpz7wj97clmm9b2h73ly-luxcorerender-2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fx5cdsq1rbmwjw510lhdhp49mva1dyzs-env.drv': 3 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/fx5cdsq1rbmwjw510lhdhp49mva1dyzs-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/70851
3 package failed to build:
embree2 ispc luxcorerender
```

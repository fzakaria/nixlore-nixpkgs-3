From: "gamb" <gamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-platform: init at 6.2.1
Date: Sat, 23 Nov 2019 17:36:38 +0000
Message-ID: <73570.rc349881771@nixpkgs.nixlore.dev>
In-Reply-To: <73570.patch.542f4c577038@nixpkgs.nixlore.dev>
References: <73570@nixpkgs.nixlore.dev> <73570.patch.542f4c577038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73570#discussion_r349881771
X-GitHub-Login: gamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/bs-platform-62.nix b/pkgs/development/compilers/bs-platform/bs-platform-62.nix
> @@ -0,0 +1,52 @@
> +{ stdenv, fetchgit, ninja, nodejs, python35 }:
> +let
> +  version = "6.2.1";
> +  ocaml-version = "4.06.1";
> +  src = fetchgit {
> +    url = "https://github.com/BuckleScript/bucklescript";
> +    rev = "59357b7a2a5063718a385438e5cb0de7bd3b5398";
> +    sha256 = "03qcdgqqybxlby6drmgnjx48mp4c1i2nxihqj3qfclkr2lmk0i1m";

As per CI the actual sha seems to vary, locally I got:
```
hash mismatch in fixed-output derivation '/nix/store/xgyxf0d20cif6wkx1ia3vw2v3kh3i77y-bucklescript-59357b7':
  wanted: sha256:03qcdgqqybxlby6drmgnjx48mp4c1i2nxihqj3qfclkr2lmk0i1m
  got:    sha256:0adc20mp74znfvjb3n9whmn66waf6c0ddminkr9spssda3m4z58k
cannot build derivation '/nix/store/17b154nfk6al2pvw7kafmcd37fz0qsqv-bs-platform-6.2.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/17b154nfk6al2pvw7kafmcd37fz0qsqv-bs-platform-6.2.1.drv' failed
```
Perhaps some complexity around git submodules.

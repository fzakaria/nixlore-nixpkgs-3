From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swipl: include GUI tools
Date: Thu, 10 Oct 2019 16:16:51 +0000
Message-ID: <70724.rc333613199@nixpkgs.nixlore.dev>
In-Reply-To: <70724.patch.e0d7a9690319@nixpkgs.nixlore.dev>
References: <70724@nixpkgs.nixlore.dev> <70724.patch.e0d7a9690319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70724#discussion_r333613199
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swi-prolog/default.nix b/pkgs/development/compilers/swi-prolog/default.nix
> @@ -25,6 +28,7 @@ stdenv.mkDerivation {
>    buildInputs = [ cacert git cmake gmp readline openssl
>      libarchive libyaml db pcre libedit libossp_uuid
>      zlib pkgconfig ]
> +  ++ (if gui then guiInputs else [])

generally i see a "withXXX" prefix used when passing flags to an expression, that way it's not confused with a package.
```suggestion
  ++ lib.optionals withGui guiInputs
```

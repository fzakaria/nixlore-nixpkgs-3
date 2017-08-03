From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc-arm-embedded: 5-2016-q2-update -> 6-2017-q2-update
Date: Thu, 03 Aug 2017 10:18:42 +0000
Message-ID: <27856.rc131104883@nixpkgs.nixlore.dev>
In-Reply-To: <27856.patch.52dd7cb82719@nixpkgs.nixlore.dev>
References: <27856@nixpkgs.nixlore.dev> <27856.patch.52dd7cb82719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27856#discussion_r131104883
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc-arm-embedded/6/default.nix b/pkgs/development/compilers/gcc-arm-embedded/6/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  urlString = "https://developer.arm.com/-/media/Files/downloads/gnu-rm/${subdir}/gcc-arm-none-eabi-${version}-${platformString}.tar.bz2";
> +
> +  src =
> +    if stdenv.isLinux then fetchurl { url=urlString; sha256="1hvwi02mx34al525sngnl0cm7dkmzxfkb1brq9kvbv28wcplp3p6"; }
> +    else if stdenv.isDarwin then fetchurl { url=urlString; sha256="0019ylpq4inq7p5gydpmc9m8ni72fz2csrjlqmgx1698998q0c3x"; }
> +    else throw "unsupported platform";
> +
> +  phases = "unpackPhase installPhase fixupPhase";

I know the previous expression was written like this, but I'd prefer if "phases" is written as a list:

```
phases = [ "unpackPhase" ... ];
```

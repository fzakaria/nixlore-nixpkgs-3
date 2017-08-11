From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc-arm-embedded: 5-2016-q2-update -> 6-2017-q2-update
Date: Fri, 11 Aug 2017 17:29:48 +0000
Message-ID: <27856.rc132741875@nixpkgs.nixlore.dev>
In-Reply-To: <27856.patch.52dd7cb82719@nixpkgs.nixlore.dev>
References: <27856@nixpkgs.nixlore.dev> <27856.patch.52dd7cb82719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27856#discussion_r132741875
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc-arm-embedded/6/default.nix b/pkgs/development/compilers/gcc-arm-embedded/6/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  urlString = "https://developer.arm.com/-/media/Files/downloads/gnu-rm/${subdir}/gcc-arm-none-eabi-${version}-${platformString}.tar.bz2";
> +
> +  src =
> +    if stdenv.isLinux then fetchurl { url=urlString; sha256="1hvwi02mx34al525sngnl0cm7dkmzxfkb1brq9kvbv28wcplp3p6"; }
> +    else if stdenv.isDarwin then fetchurl { url=urlString; sha256="0019ylpq4inq7p5gydpmc9m8ni72fz2csrjlqmgx1698998q0c3x"; }
> +    else throw "unsupported platform";
> +
> +  phases = [ "unpackPhase installPhase fixupPhase" ];

Oops, that won't work (did you try it?). Try this instead:

```
phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
```

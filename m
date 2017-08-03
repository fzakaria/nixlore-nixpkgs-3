From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc-arm-embedded: 5-2016-q2-update -> 6-2017-q2-update
Date: Thu, 03 Aug 2017 10:17:05 +0000
Message-ID: <27856.rc131104534@nixpkgs.nixlore.dev>
In-Reply-To: <27856.patch.52dd7cb82719@nixpkgs.nixlore.dev>
References: <27856@nixpkgs.nixlore.dev> <27856.patch.52dd7cb82719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27856#discussion_r131104534
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc-arm-embedded/6/default.nix b/pkgs/development/compilers/gcc-arm-embedded/6/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    cp -r * $out
> +  '';
> +
> +  dontPatchELF = true;
> +  dontStrip = true;
> +
> +  preFixup = ''
> +    for d in bin lib arm-none-eabi/bin arm-none-eabi/lib; do

What is the point of the "for d in bin ..."? Why not just find all files in $out? I'd do "find $out -type f | while read f; do ...; done".

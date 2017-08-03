From: "vinymeuh" <vinymeuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc-arm-embedded: 5-2016-q2-update -> 6-2017-q2-update
Date: Thu, 03 Aug 2017 12:12:53 +0000
Message-ID: <27856.rc131124129@nixpkgs.nixlore.dev>
In-Reply-To: <27856.rc131104534@nixpkgs.nixlore.dev>
References: <27856@nixpkgs.nixlore.dev> <27856.rc131104534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27856#discussion_r131124129
X-GitHub-Login: vinymeuh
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

My idea was to speed up the install. For example share folder contains more than 3000 files, whom vast majority are html, pdf and text files. But perhaps a bad idea ?

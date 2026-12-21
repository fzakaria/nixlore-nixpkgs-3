From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-tools: RPATH XCB/X11/wayland for vkcube dlopen
Date: Mon, 21 Dec 2026 12:37:13 +0000
Message-ID: <589648.rc5001187054@nixpkgs.nixlore.dev>
In-Reply-To: <589648.patch.72f1c3ee59aa@nixpkgs.nixlore.dev>
References: <589648@nixpkgs.nixlore.dev> <589648.patch.72f1c3ee59aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589648#discussion_r5001187054
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221123713.g3jhLsB8kYY58EkYpnavEpsUv05sCE0yEoEbWB6ct-U@z>

> diff --git a/pkgs/by-name/vu/vulkan-tools/package.nix b/pkgs/by-name/vu/vulkan-tools/package.nix
> @@ -63,7 +63,12 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> -  libraryPath = lib.strings.makeLibraryPath [ vulkan-loader ];
> +  libraryPath = lib.strings.makeLibraryPath [
> +    vulkan-loader
> +    libx11
> +    libxcb
> +    wayland

This breaks `vulkan-tools` on Darwin, since `wayland` is not supported there. https://github.com/NixOS/nixpkgs/actions/runs/44184763535?pr=589648 shows the evaluation failed:
> "Removed: linux 0, darwin 2"

I opened #605492, which avoids this by adding the libraries with `patchelf` on ELF platforms only. That also gets rid of `dontPatchELF = true;`.

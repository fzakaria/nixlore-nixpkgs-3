From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Sat, 21 Nov 2026 21:34:01 +0000
Message-ID: <584562.rc4655105414@nixpkgs.nixlore.dev>
In-Reply-To: <584562.rc4647456420@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev> <584562.rc4647456420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#discussion_r4655105414
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121213401.rc-sBh5jeovwVtCNRAoMgXRTpZ8ta1VLltezaGyEy0g@z>

> diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
> @@ -145,15 +154,38 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    ffmpeg
> +    (ffmpeg.overrideAttrs (prev: {
> +      patches =
> +        (prev.patches or [ ])
> +        ++ lib.optionals stdenv.hostPlatform.isLinux [
> +          "${finalAttrs.src}/Meta/CMake/vcpkg/overlay-ports/ffmpeg/0101-vulkan-decode-dpb-distinct-no-drm-modifiers.patch"
> +          "${finalAttrs.src}/Meta/CMake/vcpkg/overlay-ports/ffmpeg/0102-vulkan-av1-clear-unused-ref-frame-mvs.patch"
> +        ];

I have decided to remove the patch files because I cannot see any difference with and without those patches to all the issues that were reported somehow. Only one that still showed some slight issues was without the curl patch but nothing major, so we can wait for the next curl update which will probably come soon anyways with the needed backport.

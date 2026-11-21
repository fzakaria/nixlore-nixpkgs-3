From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Sat, 21 Nov 2026 08:09:46 +0000
Message-ID: <584562.rc4651510605@nixpkgs.nixlore.dev>
In-Reply-To: <584562.rc4647456420@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev> <584562.rc4647456420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#discussion_r4651510605
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121080946.kZNEIvRzAeI2bKLV32DaLi93evRkFlhC0EaWQT1U7YU@z>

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

Do you think its a bit better now? I removed the ${finalAttrs.src} part and put all the patches in the ladybird's folder.

The other options I can think of is adding something like an `extraPatches` argument to `curlMinimal`, `nghttp2` and `FFmpeg`, sort of what we might be doing here for [buildVscode](https://github.com/NixOS/nixpkgs/pull/591002), although I don't know if that would affect anything security wise.

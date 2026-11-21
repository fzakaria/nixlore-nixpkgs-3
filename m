From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Sat, 21 Nov 2026 18:33:20 +0000
Message-ID: <584562.rc4654313885@nixpkgs.nixlore.dev>
In-Reply-To: <584562.rc4647456420@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev> <584562.rc4647456420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#discussion_r4654313885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121183320.ksy7dgdGVJybMyzvzbyDCR_U2H_p8HjdLYFupgHD7Do@z>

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

That is not the problem that we use the patches from the source, but that when those packages are bumped, the patches might no longer work and those packages are so deep in, that no one can reasonble test if ladbird still works.

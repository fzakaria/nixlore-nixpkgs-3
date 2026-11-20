From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.0
Date: Fri, 20 Nov 2026 20:41:16 +0000
Message-ID: <584562.rc4647456420@nixpkgs.nixlore.dev>
In-Reply-To: <584562.patch.227cd37d05cb@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev> <584562.patch.227cd37d05cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#discussion_r4647456420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120204116.XLAKi148QxcUeP5sFL8Pl3Y5Xh9xYG5-JlWTqridUB8@z>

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

People will be mad when I merge overrideAttrs... I have no good idea how to do this.

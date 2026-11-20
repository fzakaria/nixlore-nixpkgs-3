From: "qappell" <qappell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Fri, 20 Nov 2026 22:14:48 +0000
Message-ID: <584562.rc4648315746@nixpkgs.nixlore.dev>
In-Reply-To: <584562.rc4647456420@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev> <584562.rc4647456420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#discussion_r4648315746
X-GitHub-Login: qappell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120221448.gB9fj63ZNnmWG43YPKIN6bfo4JPIyO5kcG51Q4VRxKQ@z>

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

Moving the other patches into the ladybird directory too (like alongside nghttp2-response-header-tests.patch) or fetching them separately would at least avoid referencing ${finalAttrs.src}, so ffmpeg and curl don't have to rebuild on every Ladybird bump, I think.

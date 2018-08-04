From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fetch spotify from snapcraft
Date: Sat, 04 Aug 2018 13:18:27 +0000
Message-ID: <44123.rc207708554@nixpkgs.nixlore.dev>
In-Reply-To: <44123.rc207708263@nixpkgs.nixlore.dev>
References: <44123@nixpkgs.nixlore.dev> <44123.rc207708263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44123#discussion_r207708554
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify/default.nix b/pkgs/applications/audio/spotify/default.nix
> @@ -63,7 +76,23 @@ stdenv.mkDerivation {
>  
>    unpackPhase = ''
>      runHook preUnpack
> -    dpkg-deb -x $src .
> +    unsquashfs "$src" '/usr/share/spotify' '/usr/bin/spotify' '/meta/snap.yaml'
> +    cd squashfs-root
> +    if ! grep -q 'grade: stable' meta/snap.yaml; then
> +      # Unfortunately this check is not relibale: At the moment (2018-07-26) the

Fixed, thanks.

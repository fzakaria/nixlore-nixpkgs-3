From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soulseekqt: fix icons, change unpack method, update homepage, more generic appimage handling
Date: Sun, 01 Mar 2020 15:46:34 +0000
Message-ID: <75392.rc386118405@nixpkgs.nixlore.dev>
In-Reply-To: <75392.rc386117741@nixpkgs.nixlore.dev>
References: <75392@nixpkgs.nixlore.dev> <75392.rc386117741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75392#discussion_r386118405
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/soulseekqt/default.nix b/pkgs/applications/networking/p2p/soulseekqt/default.nix
> @@ -14,46 +16,52 @@ mkDerivation rec {
> [...]
> +
> +    unsquashfs -o $offset *.AppImage
> +    sourceRoot=squashfs-root
> +  '';
>  
>    patchPhase = ''
> -    cd squashfs-root/
>      binary="$(readlink AppRun)"

to avoid https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/appimage/default.nix#L41-L49

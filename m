From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soulseekqt: fix icons, change unpack method, update homepage, more generic appimage handling
Date: Sun, 01 Mar 2020 15:07:10 +0000
Message-ID: <75392.rc386115390@nixpkgs.nixlore.dev>
In-Reply-To: <75392.patch.b979f51af485@nixpkgs.nixlore.dev>
References: <75392@nixpkgs.nixlore.dev> <75392.patch.b979f51af485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75392#discussion_r386115390
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/soulseekqt/default.nix b/pkgs/applications/networking/p2p/soulseekqt/default.nix
> @@ -14,46 +16,52 @@ mkDerivation rec {
> [...]
> +    cd $sourceRoot
> +
> +    # multiarch offset one-liner using same method as AppImage
> +    offset=$(r2 *.AppImage -nn -Nqc "pfj.elf_header @ 0" |\
> +      jq 'map({(.name): .value}) | add | .shoff + (.shnum * .shentsize)')
> +
> +    unsquashfs -o $offset *.AppImage
> +    sourceRoot=squashfs-root

this is very terse, what does this do and where is it the same method as AppImage for what?

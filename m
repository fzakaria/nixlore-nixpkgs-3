From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] appimage: refactoring extractType2 to avoid use of appimage packer
Date: Wed, 04 Mar 2020 13:47:52 +0000
Message-ID: <81572.rc387675926@nixpkgs.nixlore.dev>
In-Reply-To: <81572.patch.3443b693cc10@nixpkgs.nixlore.dev>
References: <81572@nixpkgs.nixlore.dev> <81572.patch.3443b693cc10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81572#discussion_r387675926
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -1,37 +1,48 @@
> [...]
> +          install $src ./appimage
> +
> +          # multiarch offset one-liner using same method as AppImage
> +          # see https://gist.github.com/probonopd/a490ba3401b5ef7b881d5e603fa20c93
> +          offset=$(r2 ./appimage -nn -Nqc "pfj.elf_header @ 0" |\
> +            jq 'map({(.name): .value}) | add | .shoff + (.shnum * .shentsize)')
> +
> +          unsquashfs -q -d $out -o $offset ./appimage

If you don't intend to modify `./appimage`, can't you use `$src` instead?

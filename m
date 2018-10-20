From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: fix up paths to {chroot,unshare}, small clean up
Date: Sat, 20 Oct 2018 23:23:13 +0000
Message-ID: <48754.rc226843298@nixpkgs.nixlore.dev>
In-Reply-To: <48754.patch.be63e305637a@nixpkgs.nixlore.dev>
References: <48754@nixpkgs.nixlore.dev> <48754.patch.be63e305637a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48754#discussion_r226843298
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/debootstrap/default.nix b/pkgs/tools/misc/debootstrap/default.nix
> @@ -13,63 +24,43 @@ stdenv.mkDerivation rec {
> [...]
> -    sed -i  \
> -      -e 's@\<wget\>@${wget}/bin/wget@' \
> -      functions
> +    substituteInPlace debootstrap \
> +      --replace 'CHROOT_CMD="chroot '  'CHROOT_CMD="${coreutils}/bin/chroot ' \
> +      --replace 'CHROOT_CMD="unshare ' 'CHROOT_CMD="${utillinux}/bin/unshare ' \
> +      --replace /usr/bin/dpkg ${dpkg}/bin/dpkg \
> +      --replace '#!/bin/sh' '#!/bin/bash' \

Is this not replace anyway?

From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: fix up paths to {chroot,unshare}, small clean up
Date: Sat, 20 Oct 2018 23:50:06 +0000
Message-ID: <48754.rc226843647@nixpkgs.nixlore.dev>
In-Reply-To: <48754.rc226843298@nixpkgs.nixlore.dev>
References: <48754@nixpkgs.nixlore.dev> <48754.rc226843298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48754#discussion_r226843647
X-GitHub-Login: pbogdan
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

The interpreter gets patched, yes (if that's what you meant). The issue is that the script relies on some bash-isms which is why I change `sh` to `bash` here. I left a comment on the upstream commit here that perhaps makes more sense - https://salsa.debian.org/installer-team/debootstrap/commit/15b20e644b407602288402f97fc348b00921cc54#note_48468 LMK If not!
Sorry if I misunderstood the question and thanks for the merge! Would be nice to have some sort of a backport too. The version on the stable branch is a bit behind but not working so perhaps it would be fine to backport the package updates + this commit?

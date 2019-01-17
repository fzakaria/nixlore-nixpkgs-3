From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: fix up path for modprobe
Date: Thu, 17 Jan 2019 00:09:54 +0000
Message-ID: <54029.rc248498749@nixpkgs.nixlore.dev>
In-Reply-To: <54029.rc248298561@nixpkgs.nixlore.dev>
References: <54029@nixpkgs.nixlore.dev> <54029.rc248298561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54029#discussion_r248498749
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/strongswan/default.nix b/pkgs/tools/networking/strongswan/default.nix
> @@ -53,6 +54,9 @@ stdenv.mkDerivation rec {
>      substituteInPlace src/swanctl/swanctl.h --replace "SWANCTLDIR" "\"/etc/swanctl\""
>      # glibc-2.26 reorganized internal includes
>      sed '1i#include <stdint.h>' -i src/libstrongswan/utils/utils/memory.h
> +
> +    substituteInPlace src/starter/netkey.c --replace 'modprobe ' '${kmod}/bin/modprobe '
> +    substituteInPlace src/starter/klips.c --replace 'modprobe ' '${kmod}/bin/modprobe '

I do not think there is any official policy but many maintainers prefer patches since it makes it easier to notice when the source changes.

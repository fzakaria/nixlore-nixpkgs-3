From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: fix up path for modprobe
Date: Thu, 17 Jan 2019 05:04:54 +0000
Message-ID: <54029.rc248540105@nixpkgs.nixlore.dev>
In-Reply-To: <54029.rc248298561@nixpkgs.nixlore.dev>
References: <54029@nixpkgs.nixlore.dev> <54029.rc248298561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54029#discussion_r248540105
X-GitHub-Login: cdepillabout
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

@jtojnar I've made the change to use `substituteAll` with an actual `.patch` file instead of `substituteInPlace` in commit 2449f5c.

I think this should be ready for one more final review and then merging.

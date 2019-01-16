From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: fix up path for modprobe
Date: Wed, 16 Jan 2019 14:20:22 +0000
Message-ID: <54029.rc248298561@nixpkgs.nixlore.dev>
In-Reply-To: <54029.patch.2449f5ce1b84@nixpkgs.nixlore.dev>
References: <54029@nixpkgs.nixlore.dev> <54029.patch.2449f5ce1b84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54029#discussion_r248298561
X-GitHub-Login: hedning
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

Perhaps add `"` to the pattern so won't accidentally replace code which matches `modprobe `, eg. something like this:   `'"modprobe ' '"${kmod}/bin/modprobe '`.

ref: [starter/netkey.c](https://git.strongswan.org/?p=strongswan.git;a=blob;f=src/starter/netkey.c;h=b150d3e80beed726c944c1779268e847654c16fd;hb=HEAD)

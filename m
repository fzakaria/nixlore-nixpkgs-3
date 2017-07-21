From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] network-manager-l2tp: fix configure step
Date: Fri, 21 Jul 2017 14:58:27 +0000
Message-ID: <27541.rc128783448@nixpkgs.nixlore.dev>
In-Reply-To: <27541.rc128771430@nixpkgs.nixlore.dev>
References: <27541@nixpkgs.nixlore.dev> <27541.rc128771430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27541#discussion_r128783448
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/l2tp.nix b/pkgs/tools/networking/network-manager/l2tp.nix
> @@ -25,6 +25,9 @@ stdenv.mkDerivation rec {
>      substituteInPlace ./src/nm-l2tp-service.c \
>        --replace /sbin/ipsec  ${strongswan}/bin/ipsec \
>        --replace /sbin/xl2tpd ${xl2tpd}/bin/xl2tpd
> +
> +    substituteInPlace ./autogen.sh \
> +      --replace "./configure" ": # ./configure"

Done.

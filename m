From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvmi: init at 3e4114
Date: Sat, 27 May 2017 18:01:25 +0000
Message-ID: <26162.rc118825730@nixpkgs.nixlore.dev>
In-Reply-To: <26162.patch.b03bdc33ac23@nixpkgs.nixlore.dev>
References: <26162@nixpkgs.nixlore.dev> <26162.patch.b03bdc33ac23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26162#discussion_r118825730
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvmi/default.nix b/pkgs/development/libraries/libvmi/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, xen, which, fetchFromGitHub, yacc, bison, flex, glib, libtool, autoconf, automake, pkgconfig, libvirt }:
> +
> +with stdenv.lib;
> +
> +stdenv.mkDerivation rec {
> +  name = "libvirt-${version}";
> +  version = "20170527-${stdenv.lib.strings.substring 0 7 rev}";

we prefer to have a numeric value at the end, to make it sortable for `nix-env -u`. See also https://nixos.org/nixpkgs/manual/#sec-package-naming

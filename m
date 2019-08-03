From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam: add redHatModules option
Date: Sat, 03 Aug 2019 06:00:33 +0000
Message-ID: <65636.rc310340564@nixpkgs.nixlore.dev>
In-Reply-To: <65636.patch.c654f6c22e79@nixpkgs.nixlore.dev>
References: <65636@nixpkgs.nixlore.dev> <65636.patch.c654f6c22e79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65636#discussion_r310340564
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam/default.nix b/pkgs/os-specific/linux/pam/default.nix
> @@ -1,65 +1,90 @@
> -{ stdenv, buildPackages, fetchurl, fetchpatch, flex, cracklib, db4 }:
> +{ stdenv, buildPackages, fetchurl, fetchpatch, flex, cracklib, db4, redHatModules ? false, autoreconfHook ? null, yacc ? null, pkgconfig ? null, libxslt ? null, libxml2 ? null, docbook_xsl ? null, docbook_xml_dtd_44 ? null, docbook_xml_dtd_43 ? null, w3m ? null, docbook_xml_dtd_412 ? null }:

minor, but please order attributes vertically instead of horizontally. It reduces the diff when changes are needed

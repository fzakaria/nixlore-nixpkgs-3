From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add autokey application
Date: Fri, 23 Feb 2018 14:17:18 +0000
Message-ID: <35392.rc170261448@nixpkgs.nixlore.dev>
In-Reply-To: <35392.patch.faf0faab9dc6@nixpkgs.nixlore.dev>
References: <35392@nixpkgs.nixlore.dev> <35392.patch.faf0faab9dc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35392#discussion_r170261448
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/autokey/default.nix b/pkgs/tools/X11/autokey/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchurl, python3Packages }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "autokey";
> +  version  = "0.94.0";
> +  name = "${pname}-${version}";

When using `buildPythonApplication` and `buildPythonPackage` the name attribute defaults to  `"${pname}-${version}"' so this live can be removed.

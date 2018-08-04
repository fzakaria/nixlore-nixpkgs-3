From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Sat, 04 Aug 2018 10:38:45 +0000
Message-ID: <44446.rc207705688@nixpkgs.nixlore.dev>
In-Reply-To: <44446.patch.026ec8cfb5b1@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev> <44446.patch.026ec8cfb5b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#discussion_r207705688
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/offlineimap/default.nix b/pkgs/tools/networking/offlineimap/default.nix
> @@ -1,7 +1,7 @@
> [...]
> +{ stdenv, fetchFromGitHub, python2Packages,
>    asciidoc, libxml2, libxslt, docbook_xsl }:
>  
> -pythonPackages.buildPythonApplication rec {
> +python2Packages.buildPythonApplication rec {
>    version = "7.2.1";
>    name = "offlineimap-${version}";
>    namePrefix = "";

`pname`, no `namePrefix`

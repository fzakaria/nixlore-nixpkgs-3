From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix derivation names
Date: Mon, 28 May 2018 03:18:08 +0000
Message-ID: <41162.rc191103659@nixpkgs.nixlore.dev>
In-Reply-To: <41162.patch.af9d10a91b5e@nixpkgs.nixlore.dev>
References: <41162@nixpkgs.nixlore.dev> <41162.patch.af9d10a91b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41162#discussion_r191103659
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/manuskript/default.nix b/pkgs/applications/editors/manuskript/default.nix
> @@ -1,11 +1,12 @@
>  { stdenv, zlib, fetchFromGitHub, python3Packages }:
>  
>  python3Packages.buildPythonApplication rec {
> -  name = "manuskript";
> +  pname = "manuskript";
> +  name = "${pname}-${version}";

Like with ```buildPythonPackage``` you don't need to define ```name``` here.

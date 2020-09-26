From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: init at 5.3.3
Date: Sat, 26 Sep 2020 07:39:52 +0000
Message-ID: <75772.rc495428129@nixpkgs.nixlore.dev>
In-Reply-To: <75772.patch.31ae9dd6abb9@nixpkgs.nixlore.dev>
References: <75772@nixpkgs.nixlore.dev> <75772.patch.31ae9dd6abb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75772#discussion_r495428129
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nncp/default.nix b/pkgs/tools/misc/nncp/default.nix
> @@ -0,0 +1,55 @@
> +{ stdenv, go, fetchurl, curl, perl, genericUpdater, writeShellScript }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "nncp";
> +  version = "5.3.3";
> +
> +  buildInputs = [ go ];

This should be `nativeBuildInputs`.

Also, could you please reorder the attributes as in https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887 please?

From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcstool: init at 0.1.31
Date: Tue, 19 Sep 2017 09:37:31 +0000
Message-ID: <29533.rc139642833@nixpkgs.nixlore.dev>
In-Reply-To: <29533.rc139639664@nixpkgs.nixlore.dev>
References: <29533@nixpkgs.nixlore.dev> <29533.rc139639664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29533#discussion_r139642833
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vcstool/default.nix b/pkgs/development/tools/vcstool/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchurl, python35Packages }:
> +
> +  python35Packages.buildPythonApplication rec {
> +    name = "vcstool";
> +    version = "0.1.31";
> +    #no tests
> +    doCheck = false;

Exactly the same as `buildPythonPackage`:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/wrap.sh

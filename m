From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible-lint: init at 3.4.20
Date: Sat, 03 Mar 2018 15:58:09 +0000
Message-ID: <36250.rc172020739@nixpkgs.nixlore.dev>
In-Reply-To: <36250.patch.10b1cb28a795@nixpkgs.nixlore.dev>
References: <36250@nixpkgs.nixlore.dev> <36250.patch.10b1cb28a795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36250#discussion_r172020739
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ansible-lint/default.nix b/pkgs/development/tools/ansible-lint/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, pythonPackages, fetchurl, ansible }:
> +
> +pythonPackages.buildPythonPackage rec {
> +  name = "ansible-lint-${version}";
> +  version = "3.4.20";
> +
> +  src = fetchurl {

`fetchPypi` is preferred unless tests are not included

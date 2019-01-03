From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-autosync: init at 1.0.0
Date: Thu, 03 Jan 2019 03:29:24 +0000
Message-ID: <53261.rc244907294@nixpkgs.nixlore.dev>
In-Reply-To: <53261.patch.92713b448ffb@nixpkgs.nixlore.dev>
References: <53261@nixpkgs.nixlore.dev> <53261.patch.92713b448ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53261#discussion_r244907294
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger-autosync/default.nix b/pkgs/applications/office/ledger-autosync/default.nix
> @@ -0,0 +1,22 @@
> +{ stdenv, lib, python3Packages, fetchurl }:
> +
> +python3Packages.buildPythonApplication rec {
> +  version = "1.0.0";
> +  src = fetchurl {
> +    url = "https://github.com/egh/ledger-autosync/archive/v${version}.tar.gz";

I prefer fetching from here :+1: 
We usually use `fetchPypi` but I noticed that there's no tests in that tarball. Hence the preference.

However, the hash of this archive is unstable when using `fetchurl`.
We almost always prefer `fetchFromGitHub` which solves that problem for us.

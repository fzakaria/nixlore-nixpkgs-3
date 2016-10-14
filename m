From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: add more nix-shell documentation
Date: Fri, 14 Oct 2016 07:21:31 +0000
Message-ID: <19533.rc83369188@nixpkgs.nixlore.dev>
In-Reply-To: <19533.patch.2b300c9befa5@nixpkgs.nixlore.dev>
References: <19533@nixpkgs.nixlore.dev> <19533.patch.2b300c9befa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19533#discussion_r83369188
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/README.md b/pkgs/development/r-modules/README.md
> @@ -29,6 +29,30 @@ profile. The set of available libraries can be discovered by running the
> [...]
> +environment available for other contributors, you can create a `default.nix`
> +file like so:
> +```nix
> +let
> +  pkgs = import <nixpkgs> {};
> +  stdenv = pkgs.stdenv;
> +in with pkgs; {
> +  myProject = stdenv.mkDerivation {

why not use `rWrapper.override` here as well?

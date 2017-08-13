From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] red: init at 0.6.3
Date: Sun, 13 Aug 2017 20:07:53 +0000
Message-ID: <28147.rc132851518@nixpkgs.nixlore.dev>
In-Reply-To: <28147.patch.7bd8ac64c3a4@nixpkgs.nixlore.dev>
References: <28147@nixpkgs.nixlore.dev> <28147.patch.7bd8ac64c3a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28147#discussion_r132851518
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/red/default.nix b/pkgs/development/interpreters/red/default.nix
> @@ -0,0 +1,92 @@
> +{ stdenv, stdenv_32bit, pkgsi686Linux, fetchFromGitHub, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "red-${version}";
> +  version = "0.6.3";
> +  src = fetchFromGitHub {
> +    rev = "6a43c767fa2e85d668b83f749158a18e62c30f70";

why not `"v${version}"`?

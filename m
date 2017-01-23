From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] DNSChain: fix broken package and improve service
Date: Mon, 23 Jan 2017 10:43:55 +0000
Message-ID: <22041.rc97291917@nixpkgs.nixlore.dev>
In-Reply-To: <22041.patch.2b4220df0a83@nixpkgs.nixlore.dev>
References: <22041@nixpkgs.nixlore.dev> <22041.patch.2b4220df0a83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22041#discussion_r97291917
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dnschain/default.nix b/pkgs/servers/dnschain/default.nix
> @@ -1,11 +1,51 @@
> [...]
> -# then add "coffee-script" manually as a dependecy for "dnschain"
> -# in package.nix.
> +{ stdenv, fetchFromGitHub, callPackage, makeWrapper, openssl }:
>  
>  let
> -  np = nodePackages.override { generated = ./package.nix; self = np; };
> -in
> +  nodePackages = callPackage (import ../../top-level/node-packages.nix) {

What is the motivation for the move to this construction instead of taking the package set as a parameter? Does override not work?

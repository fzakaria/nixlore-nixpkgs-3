From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beluga: 20180403 -> unstable-2020-03-11
Date: Mon, 20 Apr 2020 01:35:13 +0000
Message-ID: <84535.rc411040713@nixpkgs.nixlore.dev>
In-Reply-To: <84535.rc410733785@nixpkgs.nixlore.dev>
References: <84535@nixpkgs.nixlore.dev> <84535.rc410733785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84535#discussion_r411040713
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/beluga/default.nix b/pkgs/applications/science/logic/beluga/default.nix
> @@ -1,32 +1,38 @@
> -{ stdenv, fetchFromGitHub, ocamlPackages, omake }:
> +{ stdenv, fetchFromGitHub, ocamlPackages, rsync }:
>  
> -stdenv.mkDerivation {
> -  name = "beluga-20180403";
> +ocamlPackages.buildDunePackage {
> +  pname = "beluga";
> +  version = "unstable-20200311";

@bhipple -- sure, updated expression/commit/PR with this convention.

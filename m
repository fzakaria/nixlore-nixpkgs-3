From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.opti: init at 1.0.3
Date: Fri, 30 Nov 2018 19:30:57 +0000
Message-ID: <51033.rc237976609@nixpkgs.nixlore.dev>
In-Reply-To: <51033.patch.1d5bc1583d41@nixpkgs.nixlore.dev>
References: <51033@nixpkgs.nixlore.dev> <51033.patch.1d5bc1583d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51033#discussion_r237976609
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/opti/default.nix b/pkgs/development/ocaml-modules/opti/default.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, fetchurl, buildDunePackage }:
> +
> +buildDunePackage rec {
> +  pname = "opti";
> +  version = "1.0.3";
> +
> +  src = fetchurl {

please use `fetchFromGitHub` instead of fetchurl

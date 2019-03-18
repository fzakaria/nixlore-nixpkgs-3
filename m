From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-syslog: init at 1.5
Date: Mon, 18 Mar 2019 04:55:46 +0000
Message-ID: <57738.rc266294683@nixpkgs.nixlore.dev>
In-Reply-To: <57738.rc266205710@nixpkgs.nixlore.dev>
References: <57738@nixpkgs.nixlore.dev> <57738.rc266205710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57738#discussion_r266294683
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/syslog/default.nix b/pkgs/development/ocaml-modules/syslog/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub, ocaml, findlib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ocaml-syslog";

Users barely use the name of a package; they more likely use its attribute path: `ocamlPackages.syslog` or, if a specific version is needed, `ocaml-ng.ocamlPackages_4_07.syslog`.

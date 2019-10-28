From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.ocamlearlybird: init at 0.1.5; ocamlPackages.angstrom: 0.10.0 -> 0.12.1
Date: Mon, 28 Oct 2019 16:15:19 +0000
Message-ID: <72171.rc339657356@nixpkgs.nixlore.dev>
In-Reply-To: <72171.patch.46eacf359be1@nixpkgs.nixlore.dev>
References: <72171@nixpkgs.nixlore.dev> <72171.patch.46eacf359be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72171#discussion_r339657356
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/angstrom-async/default.nix b/pkgs/development/ocaml-modules/angstrom-async/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +buildDunePackage rec {
> +  pname = "angstrom-async";
> +  version = "0.12.1";
> +
> +  minimumOCamlVersion = "4.04.1";
> +
> +  src = fetchFromGitHub {

You can “inherit” this attribute and a few other ones (“version”, most of “meta”) from the “angstrom” derivation.

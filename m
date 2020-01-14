From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml-lens: () -> 1.2.3
Date: Tue, 14 Jan 2020 06:09:04 +0000
Message-ID: <77656.rc366165421@nixpkgs.nixlore.dev>
In-Reply-To: <77656.patch.182961ef85d6@nixpkgs.nixlore.dev>
References: <77656@nixpkgs.nixlore.dev> <77656.patch.182961ef85d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77656#discussion_r366165421
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lens/default.nix b/pkgs/development/ocaml-modules/lens/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, fetchurl, ppx_deriving, ppxfind, buildDunePackage }:
> +
> +buildDunePackage rec {
> +  pname = "lens";
> +  version = "1.2.3";
> +
> +  src = fetchurl {

Please use `fetchzip` or `fetchFromGitHub`: these generated source archives may change over time.

From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-changelog-generator: init at v1.14.3
Date: Sat, 15 Dec 2018 10:54:55 +0000
Message-ID: <52176.rc241945893@nixpkgs.nixlore.dev>
In-Reply-To: <52176.patch.82d9c2b093e6@nixpkgs.nixlore.dev>
References: <52176@nixpkgs.nixlore.dev> <52176.patch.82d9c2b093e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52176#discussion_r241945893
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/github-changelog-generator/default.nix b/pkgs/development/tools/github-changelog-generator/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, lib, bundlerEnv, ruby, fetchFromGitHub,  makeWrapper}:
> +let
> +  env = bundlerEnv {
> +    inherit ruby;
> +    name = "github-changelog-generator-env";
> +    gemdir = ./.;
> +  };
> +in stdenv.mkDerivation rec {

This whole derivation looks redundant to me? What does it get you that just exporting the `bundlerEnv` doesn’t?

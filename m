From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] operator-sdk: init at 0.18.2
Date: Wed, 29 Jan 2020 19:41:41 +0000
Message-ID: <78451.rc372591896@nixpkgs.nixlore.dev>
In-Reply-To: <78451.rc372478748@nixpkgs.nixlore.dev>
References: <78451@nixpkgs.nixlore.dev> <78451.rc372478748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78451#discussion_r372591896
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/operator-sdk/default.nix b/pkgs/development/tools/operator-sdk/default.nix
> @@ -0,0 +1,33 @@
> +{ buildGoModule, go, lib, fetchFromGitHub, makeWrapper, ... }:
> +
> +buildGoModule rec {
> +  name = "operator-sdk";

From [nixpkgs manual](https://nixos.org/nixpkgs/manual):
> For convenience, you can also use pname and version attributes and mkDerivation will automatically set name to "${pname}-${version}" by default. Since RFC 0035, this is preferred for packages in Nixpkgs, as it allows us to reuse the version easily

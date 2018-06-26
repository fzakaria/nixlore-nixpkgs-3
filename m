From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add saml2aws package
Date: Tue, 26 Jun 2018 11:50:24 +0000
Message-ID: <42605.rc198113305@nixpkgs.nixlore.dev>
In-Reply-To: <42605.patch.57183eef638c@nixpkgs.nixlore.dev>
References: <42605@nixpkgs.nixlore.dev> <42605.patch.57183eef638c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42605#discussion_r198113305
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/saml2aws/default.nix b/pkgs/tools/security/saml2aws/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "saml2aws-${version}";
> +  version = "2.6.1";
> +  rev = "v${version}";

`rev` does not need to be an attribute of the derivation, only on the `src`.

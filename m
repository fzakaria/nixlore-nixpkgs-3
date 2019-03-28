From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flat-remix-icon-theme: init at 20191018
Date: Thu, 28 Mar 2019 17:49:48 +0000
Message-ID: <57659.rc270126621@nixpkgs.nixlore.dev>
In-Reply-To: <57659.patch.8b2e1676ba9a@nixpkgs.nixlore.dev>
References: <57659@nixpkgs.nixlore.dev> <57659.patch.8b2e1676ba9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57659#discussion_r270126621
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/flat-remix-icon-theme/default.nix b/pkgs/data/icons/flat-remix-icon-theme/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchFromGitHub, gtk3 }:
> +
> +stdenv.mkDerivation rec {
> +  name = "${package-name}-${version}";
> +  package-name = "flat-remix-icon-theme";

Use `pname` instead, then you don't need to set the name either and you can remove the `rec` too.

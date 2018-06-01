From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dep2nix: init at 0.0.1
Date: Fri, 01 Jun 2018 19:14:00 +0000
Message-ID: <41352.rc192490654@nixpkgs.nixlore.dev>
In-Reply-To: <41352.rc192447140@nixpkgs.nixlore.dev>
References: <41352@nixpkgs.nixlore.dev> <41352.rc192447140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41352#discussion_r192490654
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dep2nix/default.nix b/pkgs/development/tools/dep2nix/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchFromGitHub, buildGoPackage
> +, makeWrapper, nix-prefetch-git }:
> +
> +buildGoPackage rec {
> +  name = "dep2nix-${version}";
> +  version = "0.0.1";
> +
> +  goPackagePath = "github.com/nixcloud.io/dep2nix";

Also fixed upstream: https://github.com/nixcloud/dep2nix/pull/11

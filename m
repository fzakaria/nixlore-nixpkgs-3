From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add spruned application and nixos module
Date: Thu, 15 Nov 2018 03:31:56 +0000
Message-ID: <50382.rc233702521@nixpkgs.nixlore.dev>
In-Reply-To: <50382.patch.e34041c3b766@nixpkgs.nixlore.dev>
References: <50382@nixpkgs.nixlore.dev> <50382.patch.e34041c3b766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50382#discussion_r233702521
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/spruned/default.nix b/pkgs/applications/altcoins/spruned/default.nix
> @@ -0,0 +1,47 @@
> +{ stdenv, pythonPackages }:
> +
> +with stdenv.lib;
> +pythonPackages.buildPythonApplication rec {
> +  pname = "spruned";
> +  name = "${pname}-${version}";

this line is unneeded because it is automatically done by `buildPythonApplication`

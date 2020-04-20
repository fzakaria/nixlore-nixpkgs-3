From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonplus: init at 0.3.8
Date: Mon, 20 Apr 2020 15:18:48 +0000
Message-ID: <85610.rc411464318@nixpkgs.nixlore.dev>
In-Reply-To: <85610.patch.6ef9be401aec@nixpkgs.nixlore.dev>
References: <85610@nixpkgs.nixlore.dev> <85610.patch.6ef9be401aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85610#discussion_r411464318
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/moonplus/default.nix b/pkgs/development/compilers/moonplus/default.nix
> @@ -0,0 +1,24 @@
> +{ fetchFromGitHub, stdenv }:
> +
> +stdenv.mkDerivation rec {
> +  name = "MoonPlus";

This should be `pname` instead. By default `name` is `${pname}-${version}`, by overriding it you end up with a derivation name that doesn't contain the version.

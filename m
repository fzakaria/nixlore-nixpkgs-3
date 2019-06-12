From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amp: init at 2019.06.11
Date: Wed, 12 Jun 2019 00:29:38 +0000
Message-ID: <62978.rc292708675@nixpkgs.nixlore.dev>
In-Reply-To: <62978.rc292705757@nixpkgs.nixlore.dev>
References: <62978@nixpkgs.nixlore.dev> <62978.rc292705757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62978#discussion_r292708675
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/amp/default.nix b/pkgs/applications/editors/amp/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, openssl, pkgconfig, python3, xorg, cmake, libgit2 }:
> +
> +rustPlatform.buildRustPackage {
> +  name = "amp";
> +  # The latest release (0.5.2) does not compile, so we use a git snapshot instead.
> +  version = "2019.06.11";

Also, with your convention, if you combine ``${pname}-${version}`` then Nix won't recognize ``unstable`` as part of the version number as it does not start with a number.

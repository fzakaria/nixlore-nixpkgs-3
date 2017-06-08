From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] erlang: refactor to generalize Erlang/OTP derivations
Date: Thu, 08 Jun 2017 09:30:21 +0000
Message-ID: <26381.rc120840564@nixpkgs.nixlore.dev>
In-Reply-To: <26381.rc120019651@nixpkgs.nixlore.dev>
References: <26381@nixpkgs.nixlore.dev> <26381.rc120019651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26381#discussion_r120840564
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
> @@ -0,0 +1,95 @@
> +{ pkgs, stdenv, callPackage }:
> +
> +rec {
> +  lib = import ../development/beam-modules/lib.nix { inherit pkgs; };
> +
> +  inherit (pkgs) darwin wxGTK30;

Moved these to arguments of this file (i.e. lambda defined at top level of this file)

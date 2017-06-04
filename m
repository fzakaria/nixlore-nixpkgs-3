From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] erlang: refactor to generalize Erlang/OTP derivations
Date: Sun, 04 Jun 2017 20:13:00 +0000
Message-ID: <26381.rc120019651@nixpkgs.nixlore.dev>
In-Reply-To: <26381.patch.c9cb6403d3c7@nixpkgs.nixlore.dev>
References: <26381@nixpkgs.nixlore.dev> <26381.patch.c9cb6403d3c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26381#discussion_r120019651
X-GitHub-Login: LnL7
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

these can be moved to the arguments, now they end up in the `beam` attrset

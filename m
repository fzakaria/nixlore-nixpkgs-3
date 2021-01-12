From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whitebophir: init at 1.7.0 (package and service)
Date: Tue, 12 Jan 2021 20:50:27 +0000
Message-ID: <85842.rc556085112@nixpkgs.nixlore.dev>
In-Reply-To: <85842.patch.deb9c1d027e8@nixpkgs.nixlore.dev>
References: <85842@nixpkgs.nixlore.dev> <85842.patch.deb9c1d027e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85842#discussion_r556085112
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/whitebophir/node-packages.nix b/pkgs/servers/web-apps/whitebophir/node-packages.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +{pkgs ? import <nixpkgs> {
> +    inherit system;
> +  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-12_x"}:
> +
> +let
> +  nodeEnv = import ../../../development/node-packages/node-env.nix {
> +    inherit (pkgs) stdenv python2 utillinux runCommand writeTextFile;

Due to recent nixpkgs changes you need to use `util-linux` here now (that's what CI complains about)

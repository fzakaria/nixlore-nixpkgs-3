From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cplex: init at 12.8
Date: Sat, 04 Aug 2018 14:23:26 +0000
Message-ID: <44029.rc207709787@nixpkgs.nixlore.dev>
In-Reply-To: <44029.patch.7aa1e37b2e64@nixpkgs.nixlore.dev>
References: <44029@nixpkgs.nixlore.dev> <44029.patch.7aa1e37b2e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44029#discussion_r207709787
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
> @@ -0,0 +1,81 @@
> +{ stdenv, makeWrapper, openjdk, gtk2, xorg, glibcLocales, releasePath ? null }:

Alternate suggestion I think I'd prefer: Use the `config` attribute here instead, and use `config.cplex.releasePath` to get the path. Then users using nix-env will have it easy to make it work, it just needs a `{ cplex.releasePath = ...; }` in their `~/.config/nixpkgs/config.nix`. This could then also be documented in the error message: "Set `cplex.releasePath = /path/to/download;` in your ~/.config/nixpkgs/config.nix for `nix-*` commands, or `config.cplex.releasePath = /path/to/download;` in your `configuration.nix` for NixOS ..."

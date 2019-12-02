From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caddy2: init at 2.0.0-beta10
Date: Mon, 02 Dec 2019 22:26:12 +0000
Message-ID: <74843.rc352892188@nixpkgs.nixlore.dev>
In-Reply-To: <74843.patch.61780e82ca76@nixpkgs.nixlore.dev>
References: <74843@nixpkgs.nixlore.dev> <74843.patch.61780e82ca76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74843#discussion_r352892188
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/caddy/v2.nix b/pkgs/servers/caddy/v2.nix
> @@ -0,0 +1,16 @@
> +{ stdenv, callPackage, buildGoModule, fetchFromGitHub }:
> +
> +let
> +  inherit (callPackage ./common.nix { }) common utils;
> +  inherit (utils) fetchFromCaddyServer;
> +in buildGoModule (common // rec {

did you try building it with `vgo2nix`?

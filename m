From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caddy2: init at 2.0.0-beta10
Date: Mon, 02 Dec 2019 22:25:57 +0000
Message-ID: <74843.rc352892081@nixpkgs.nixlore.dev>
In-Reply-To: <74843@nixpkgs.nixlore.dev>
References: <74843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74843#discussion_r352892081
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
> @@ -1,16 +1,13 @@
> -{ stdenv, buildGoModule, fetchFromGitHub }:
> +{ stdenv, callPackage, buildGoModule, fetchFromGitHub }:
>  
> -buildGoModule rec {
> -  pname = "caddy";
> +let
> +  inherit (callPackage ./common.nix { }) common utils;
> +  inherit (utils) fetchFromCaddyServer;

I stumbled over this - we just use it in two places, please inline the `fetchFromGitHub` in these two locations.

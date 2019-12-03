From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caddy2: init at 2.0.0-beta10
Date: Tue, 03 Dec 2019 11:38:10 +0000
Message-ID: <74843.rc353128546@nixpkgs.nixlore.dev>
In-Reply-To: <74843.rc352892188@nixpkgs.nixlore.dev>
References: <74843@nixpkgs.nixlore.dev> <74843.rc352892188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74843#discussion_r353128546
X-GitHub-Login: Br1ght0ne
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

Sady, doesn't work:

```
panic: Error processing import path "github.com/Azure/go-autorest/autorest/validation": exit status 1

goroutine 1 [running]:
main.main()
	/build/go/src/github.com/adisbladis/vgo2nix/main.go:239 +0x71a
```

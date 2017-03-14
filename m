From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordpress: security upgrade: 4.7.2 -> 4.7.3 & other improvements
Date: Tue, 14 Mar 2017 13:28:01 +0000
Message-ID: <23837.rc105906280@nixpkgs.nixlore.dev>
In-Reply-To: <23837.rc105889368@nixpkgs.nixlore.dev>
References: <23837@nixpkgs.nixlore.dev> <23837.rc105889368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23837#discussion_r105906280
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wordpress.nix b/nixos/tests/wordpress.nix
> @@ -10,14 +10,10 @@ import ./make-test.nix ({ pkgs, ... }:
>      { web =
>          { config, pkgs, ... }:
>          {
> -          services.mysql.enable = true;
> -          services.mysql.package = pkgs.mysql;
> -          services.mysql.initialScript = pkgs.writeText "start.sql" ''
> -            CREATE DATABASE wordpress;

Because this is already being done in the [startupScript](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/apache-httpd/wordpress.nix#L255).

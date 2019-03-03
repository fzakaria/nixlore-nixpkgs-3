From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Sun, 03 Mar 2019 14:07:18 +0000
Message-ID: <56720.rc261869015@nixpkgs.nixlore.dev>
In-Reply-To: <56720.rc261840260@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev> <56720.rc261840260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#discussion_r261869015
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/redmine.nix b/nixos/tests/redmine.nix
> @@ -10,18 +10,19 @@ let
>    redmineTest = package: makeTest {
>      machine =
>        { config, pkgs, ... }:
> -      { services.mysql.enable = true;
> -        services.mysql.package = pkgs.mariadb;
> -        services.mysql.ensureDatabases = [ "redmine" ];
> -        services.mysql.ensureUsers = [
> +      { services.postgresql.enable = true;

Sounds good

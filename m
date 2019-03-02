From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Sat, 02 Mar 2019 20:09:53 +0000
Message-ID: <56720.rc261840260@nixpkgs.nixlore.dev>
In-Reply-To: <56720.patch.7f3d0aee1c4f@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev> <56720.patch.7f3d0aee1c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#discussion_r261840260
X-GitHub-Login: danbst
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

Can you make redmine+postgresql a separate test? So both mysql and pg backends are tested?
In the end there will be 3 tests (3+mysql, 4+mysql, 4+pg)

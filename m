From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-test: Allow overriding kernel packages
Date: Fri, 20 Sep 2019 22:14:20 +0000
Message-ID: <67203.rc326819859@nixpkgs.nixlore.dev>
In-Reply-To: <67203.rc326797324@nixpkgs.nixlore.dev>
References: <67203@nixpkgs.nixlore.dev> <67203.rc326797324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67203#discussion_r326819859
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
> @@ -1,5 +1,5 @@
>  { system ? builtins.currentSystem,
> -  config ? {},
> +  config ? { boot.kernelPackages = pkgs.linuxPackages_latest; },
>    pkgs ? import ../.. { inherit system config; }

The purpose of doing this was precisely to let users (e.g. me) pass a NixOS configuration in. You can do that with a fair number of other tests, and it's basically the main reason to run tests locally.

Ideally I'd like to make it work for all of them, with the same interface, letting me add a --run-tests option to nixos-rebuild.

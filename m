From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/unit: update service configuration and update unit to 1.17
Date: Thu, 30 Apr 2020 16:56:12 +0000
Message-ID: <85225.rc418153406@nixpkgs.nixlore.dev>
In-Reply-To: <85225.rc417630990@nixpkgs.nixlore.dev>
References: <85225@nixpkgs.nixlore.dev> <85225.rc417630990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85225#discussion_r418153406
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-servers/unit-php.nix b/nixos/tests/web-servers/unit-php.nix
> @@ -0,0 +1,97 @@
> [...]
> +  name = "unit-php-test";
> +  meta.maintainers = with pkgs.stdenv.lib.maintainers; [ izorkin ];
> +
> +  machine = { config, lib, pkgs, ... }: {
> +    nixpkgs.overlays = [
> +      (self: super: {
> +        unit-test = pkgs.unit.override {
> +          withPHP72 = true;

Yes, it’s available to switch between versions without rebuilding the package. Available for testing scripts in different php versions

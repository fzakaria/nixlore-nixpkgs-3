From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/unit: update service configuration and update unit to 1.17
Date: Wed, 29 Apr 2020 21:44:35 +0000
Message-ID: <85225.rc417630990@nixpkgs.nixlore.dev>
In-Reply-To: <85225.patch.ca2145bdfc83@nixpkgs.nixlore.dev>
References: <85225@nixpkgs.nixlore.dev> <85225.patch.ca2145bdfc83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85225#discussion_r417630990
X-GitHub-Login: Mic92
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

Do you expect a lot of breakages between different php versions? This compiles a unit version just for test itself. In other words we test a unit variant that we is not in nixpkgs itself. Apart from that it looks good.

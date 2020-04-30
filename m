From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/unit: update service configuration and update unit to 1.17
Date: Thu, 30 Apr 2020 04:45:02 +0000
Message-ID: <85225.rc417750389@nixpkgs.nixlore.dev>
In-Reply-To: <85225.rc417630990@nixpkgs.nixlore.dev>
References: <85225@nixpkgs.nixlore.dev> <85225.rc417630990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85225#discussion_r417750389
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

This test checks the simultaneous working of several versions of php. 
Is it possible to enable all php versions by default?
```
diff --git a/pkgs/servers/http/unit/default.nix b/pkgs/servers/http/unit/default.nix
index 407882f176e..57829711e6e 100644
--- a/pkgs/servers/http/unit/default.nix
+++ b/pkgs/servers/http/unit/default.nix
@@ -1,8 +1,8 @@
 { stdenv, fetchFromGitHub, which
 , withPython2 ? false, python2
 , withPython3 ? true, python3, ncurses
-, withPHP72 ? false, php72
-, withPHP73 ? false, php73
+, withPHP72 ? true, php72
+, withPHP73 ? true, php73
 , withPHP74 ? true, php74
 , withPerl528 ? false, perl528
 , withPerl530 ? true, perl530

```

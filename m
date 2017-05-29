From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Mon, 29 May 2017 12:02:19 +0000
Message-ID: <25980.rc118922598@nixpkgs.nixlore.dev>
In-Reply-To: <25980.patch.998d011e426c@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev> <25980.patch.998d011e426c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#discussion_r118922598
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler-env/test.nix b/pkgs/development/ruby-modules/bundler-env/test.nix
> @@ -0,0 +1,67 @@
> [...]
> +Confusingly, the ideal result ends with something like:
> +error: build of ‘/nix/store/3245f3dcl2wxjs4rci7n069zjlz8qg85-test-results.tap.drv’ failed
> +*/
> +{ stdenv, writeText, lib, ruby, defaultGemConfig, callPackage }@defs:
> +let
> +  test = import ./testing.nix;
> +  tap = import ./tap-support.nix;
> +  stubs = import ./stubs.nix defs;

awesome

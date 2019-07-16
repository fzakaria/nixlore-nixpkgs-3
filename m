From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Tue, 16 Jul 2019 17:28:24 +0000
Message-ID: <64309.rc304031168@nixpkgs.nixlore.dev>
In-Reply-To: <64309.patch.7c8ea897be91@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.patch.7c8ea897be91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r304031168
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/clight.nix b/nixos/modules/services/x11/clight.nix
> @@ -0,0 +1,149 @@
> [...]
> +      type = types.str;
> +      default = "";
> +      description = ''
> +        Additional configuration to pass to clight.conf.
> +      '';
> +    };
> +
> +    extraOptions = mkOption {

I think the approach I describe in NixOS/rfcs#42 is a perfect fit for here: Instead of having these stringly-typed `extra*` options, have a `settings` option of a type like `attrsOf (nullOr (either str (either int (listOf float)))` (and whatever else can go in the config file), then convert that option to the config file string.

This then allows users to override settings and have them work in a composable way. It also seems that you can specify everything in the configuration file, so command line options aren't needed (and would only make it more complicated).

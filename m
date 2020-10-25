From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dovecot: More sieve options and precompiling of scripts
Date: Sun, 25 Oct 2020 08:24:57 +0000
Message-ID: <35536.rc511564410@nixpkgs.nixlore.dev>
In-Reply-To: <35536.patch.01155394b0af@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev> <35536.patch.01155394b0af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536#discussion_r511564410
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -7,7 +7,90 @@ let
> [...]
> +  scriptType = types.coercedTo types.lines sieveToPath types.path;
> +
> +  compileSieveScripts = pkgs.buildSieveScripts {
> +    name = "dovecot2-sieveScripts";
> +      plugins = cfg.sieve.plugins;
> +      extensions = cfg.sieve.extensions;
> +      globalExtensions = cfg.sieve.globalExtensions;
> +      phases = ["buildPhase" "installPhase" "fixupPhase"];

It is recommended to use `dontConfigure` instead of defining your own list of phases.

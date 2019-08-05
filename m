From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add x2goserver module
Date: Mon, 05 Aug 2019 08:26:08 +0000
Message-ID: <65283.rc310489220@nixpkgs.nixlore.dev>
In-Reply-To: <65283.rc310411041@nixpkgs.nixlore.dev>
References: <65283@nixpkgs.nixlore.dev> <65283.rc310411041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65283#discussion_r310489220
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/x2goserver.nix b/nixos/modules/programs/x2goserver.nix
> @@ -0,0 +1,121 @@
> [...]
> +let
> +  cfg = config.programs.x2goserver;
> +
> +  defaults = {
> +    log = { "loglevel" = cfg.logLevel; };
> +    x2goagent = { "port_randomization" = "pure-random"; };
> +    superenicer = { "enable" = "no"; };
> +    telekinesis = { "enable" = "no"; };

These are the defaults set in the configuration file included in the source distribution. I'll take them out, and see if anything breaks.

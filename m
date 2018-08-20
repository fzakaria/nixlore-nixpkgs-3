From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: make configurable, can whitelist applications
Date: Mon, 20 Aug 2018 14:55:10 +0000
Message-ID: <45306.rc211292502@nixpkgs.nixlore.dev>
In-Reply-To: <45306.patch.807f3f3b888e@nixpkgs.nixlore.dev>
References: <45306@nixpkgs.nixlore.dev> <45306.patch.807f3f3b888e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45306#discussion_r211292502
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -61,6 +186,104 @@ in
> [...]
> +    # Configuration file for Geoclue
> +
> +    # Agent configuration options
> +    [agent]
> +
> +    # Whitelist of desktop IDs (without .desktop part) of all agents we recognise,
> +    # separated by a ';'.
> +    whitelist=${optionalString cfg.enableDemoAgent semiColon "geoclue-demo-agent"}${semiColon "gnome-shell"}${semiColon cfg.extraWhitelistedAgents}

This should not work for many reasons. I would try something like `whitelist=${let whitelist = optional cfg.enableDemoAgent "geoclue-demo-agent" ++ singleton "gnome-shell" ++ cfg.extraWhitelistedAgents; in semiColon whitelist}`

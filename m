From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/geoclue2: make configurable, can whitelist applications
Date: Sat, 18 Aug 2018 14:24:21 +0000
Message-ID: <45306.rc211077300@nixpkgs.nixlore.dev>
In-Reply-To: <45306.patch.807f3f3b888e@nixpkgs.nixlore.dev>
References: <45306@nixpkgs.nixlore.dev> <45306.patch.807f3f3b888e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45306#discussion_r211077300
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -61,6 +88,106 @@ in
> [...]
> +    # Configuration file for Geoclue
> +
> +    # Agent configuration options
> +    [agent]
> +
> +    # Whitelist of desktop IDs (without .desktop part) of all agents we recognise,
> +    # separated by a ';'.
> +    whitelist=${lib.optionalString cfg.enableDemoAgent "geoclue-demo-agent;"}gnome-shell;${concatStringsSep ";" cfg.extraWhitelistedAgents}

lib should not be necessary here

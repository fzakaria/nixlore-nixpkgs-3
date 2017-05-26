From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault: 0.6.5 -> 0.7.2 with service
Date: Fri, 26 May 2017 16:50:53 +0000
Message-ID: <26130.rc118744500@nixpkgs.nixlore.dev>
In-Reply-To: <26130.rc118741010@nixpkgs.nixlore.dev>
References: <26130@nixpkgs.nixlore.dev> <26130.rc118741010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26130#discussion_r118744500
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
> @@ -0,0 +1,196 @@
> [...]
> +
> +    storage "${cfg.storage.backend}" {
> +      ${cfg.storage.extraConfig}
> +    }
> +
> +    ${if cfg.telemetry.extraConfig != "" then "
> +      telemetry { 
> +        ${if cfg.telemetry.disable_hostname then "disable_hostname = \"true\"" else ""}

No need of this parameter if you doesn't set telemetry destination in extraConfig like a statsd, circonus or statsite...

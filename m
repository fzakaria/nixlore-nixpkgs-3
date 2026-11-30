From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Mon, 30 Nov 2026 06:56:25 +0000
Message-ID: <543514.rc4735857435@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4735857435
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130065625.Q1SmFZv5wezp-yQL0eYoM_hYFra70iixi7ZEpJpi4LI@z>

> diff --git a/nixos/modules/services/web-apps/openlist.nix b/nixos/modules/services/web-apps/openlist.nix
> @@ -0,0 +1,398 @@
> [...]
> +    systemd.services.openlist = {
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      preStart = ''
> +        umask 0077
> +        mkdir -p ${cfg.stateDir}
> +        ${utils.genJqSecretsReplacementSnippet cfg.settings "/run/openlist/new"}

Consider using `utils.genJqSecretsReplacement { loadCredential = true; }` instead of `genJqSecretsReplacementSnippet`, and adding `secretsReplacement.credentials` to `serviceConfig.LoadCredential`. That way secret files can stay `0400 root:root` without needing to be readable by the `openlist` user.

(Also `umask 0077` and `mkdir -p ${cfg.stateDir}` above are redundant since `UMask = "0077"` and `StateDirectory` already handle them.)

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrascale: init at 1.8.2; nixos/hydrascale: init
Date: Wed, 18 Nov 2026 13:59:41 +0000
Message-ID: <569707.rc4615141335@nixpkgs.nixlore.dev>
In-Reply-To: <569707.patch.6592933ca7b7@nixpkgs.nixlore.dev>
References: <569707@nixpkgs.nixlore.dev> <569707.patch.6592933ca7b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569707#discussion_r4615141335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118135941.pdZx3j-wI9gtCHlpSr6pYBT93uaKGHIPVh3MEqPgMqU@z>

> diff --git a/nixos/modules/services/networking/hydrascale.nix b/nixos/modules/services/networking/hydrascale.nix
> @@ -0,0 +1,120 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    # the default path, so the CLI (`hydrascale status`, `hydrascale tailscale <id> -- ...`)
> +    # finds the same file as the daemon
> +    environment.etc."hydrascale/config.yaml" = {
> +      source = settingsFormat.generate "hydrascale.yaml" cfg.settings;
> +      mode = "0644";

Why make the file writable? it is overwriten anyhow

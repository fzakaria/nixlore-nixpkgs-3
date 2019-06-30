From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: add autoSuspend option
Date: Sun, 30 Jun 2019 21:52:41 +0000
Message-ID: <63790.rc298850968@nixpkgs.nixlore.dev>
In-Reply-To: <63790.patch.7c854aa97467@nixpkgs.nixlore.dev>
References: <63790@nixpkgs.nixlore.dev> <63790.patch.7c854aa97467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63790#discussion_r298850968
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -176,10 +184,33 @@ in
> [...]
> +      customDconf = pkgs.writeTextFile {
> +        name = "gdm-dconf";
> +        destination = "/dconf/gdm-custom";
> +        text = ''
> +          ${optionalString (!cfg.gdm.autoSuspend) ''
> +            [org/gnome/settings-daemon/plugins/power]
> +            sleep-inactive-ac-timeout=0
> +            sleep-inactive-battery-timeout=0

I think we should also set `sleep-inactive-{ac,battery}-type` to `nothing`.

From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Walabot SDK and module
Date: Mon, 26 Nov 2018 13:48:50 +0000
Message-ID: <46654.rc236260276@nixpkgs.nixlore.dev>
In-Reply-To: <46654.patch.8ef03373511b@nixpkgs.nixlore.dev>
References: <46654@nixpkgs.nixlore.dev> <46654.patch.8ef03373511b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46654#discussion_r236260276
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/walabot.nix b/nixos/modules/services/hardware/walabot.nix
> @@ -0,0 +1,46 @@
> [...]
> +    systemd.services.walabot-hardware = {
> +      description = "Installs the Walabot SDK database";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig.Type = "oneshot";
> +      script = ''
> +        if [ ! -d "/var/lib/walabot" ]; then
> +          mkdir -p /var/lib
> +          cp -r ${pkgs.walabot-sdk}/var/lib/walabot /var/lib/

How is this supposed to work when upgrading? Supposedly `pkgs.walabot-sdk` would be bumped, but it wouldn't be copied again to `/var/lib` as the directory would already exist.

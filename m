From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/freeswitch: init
Date: Tue, 07 Jan 2020 15:00:20 +0000
Message-ID: <76821.rc363788458@nixpkgs.nixlore.dev>
In-Reply-To: <76821.rc363572465@nixpkgs.nixlore.dev>
References: <76821@nixpkgs.nixlore.dev> <76821.rc363572465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76821#discussion_r363788458
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/freeswitch.nix b/nixos/modules/services/misc/freeswitch.nix
> @@ -0,0 +1,91 @@
> [...]
> +  config = mkIf cfg.enable {
> +    environment.etc.freeswitch = mkIf cfg.enableReload {
> +      source = configDirectory;
> +    };
> +    systemd.services.freeswitch-config-reload = mkIf cfg.enableReload {
> +      restartTriggers = [ configDirectory ];
> +      script = ''
> +        ${pkgs.systemd}/bin/systemctl try-reload-or-restart freeswitch.service

Done.

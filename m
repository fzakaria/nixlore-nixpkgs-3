From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/freeswitch: init
Date: Tue, 07 Jan 2020 02:50:24 +0000
Message-ID: <76821.rc363572465@nixpkgs.nixlore.dev>
In-Reply-To: <76821.patch.0a43e431ca85@nixpkgs.nixlore.dev>
References: <76821@nixpkgs.nixlore.dev> <76821.patch.0a43e431ca85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76821#discussion_r363572465
X-GitHub-Login: infinisil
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

You can set `serviceConfig.ExecStart = "${pkgs.systemd}/bin/systemctl ...` directly

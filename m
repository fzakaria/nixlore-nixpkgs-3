From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/freeswitch: init
Date: Tue, 07 Jan 2020 02:59:33 +0000
Message-ID: <76821.rc363574018@nixpkgs.nixlore.dev>
In-Reply-To: <76821.patch.0a43e431ca85@nixpkgs.nixlore.dev>
References: <76821@nixpkgs.nixlore.dev> <76821.patch.0a43e431ca85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76821#discussion_r363574018
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/freeswitch.nix b/nixos/modules/services/misc/freeswitch.nix
> @@ -0,0 +1,91 @@
> [...]
> +      restartTriggers = [ configDirectory ];
> +      script = ''
> +        ${pkgs.systemd}/bin/systemctl try-reload-or-restart freeswitch.service
> +      '';
> +      serviceConfig.RemainAfterExit = true;
> +      serviceConfig.Type = "oneshot";
> +      wants = [ "freeswitch.service" ];
> +      wantedBy = [ "multi-user.target" ];

I think using `before = [ "freeswitch.service" ]` would be better, because with `after`, this service starts after freeswitch, meaning it will reload it right after it was just started which isn't necessary. If `before` is used, it will try to reload/restart it but since it's not running won't actually do anything at all.

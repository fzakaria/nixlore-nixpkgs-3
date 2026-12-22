From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi: add /run/avahi-daemon to ReadWritePaths=
Date: Tue, 22 Dec 2026 15:52:42 +0000
Message-ID: <602614.rc5019893334@nixpkgs.nixlore.dev>
In-Reply-To: <602614.rc5016168213@nixpkgs.nixlore.dev>
References: <602614@nixpkgs.nixlore.dev> <602614.rc5016168213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602614#discussion_r5019893334
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -581,6 +581,7 @@ in
>            Type = "dbus";
>            ExecStart = "${cfg.package}/sbin/avahi-daemon --syslog -f ${avahiDaemonConf} ${lib.optionalString cfg.debug "--debug"}";
>            ConfigurationDirectory = "avahi/services";
> +          ReadWritePaths = [ "/run/avahi-daemon" ];

`RuntimeDirectory = "avahi-daemon"` would tie the lifetime of `/run/avahi-daemon` to `avahi-daemon.service`. At least how the module is currently setup, that that directory needs to live longer to hold `/run/avahi-daemon/socket` properly.

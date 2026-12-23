From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi: add /run/avahi-daemon to ReadWritePaths=
Date: Wed, 23 Dec 2026 14:10:30 +0000
Message-ID: <602614.rc5033686544@nixpkgs.nixlore.dev>
In-Reply-To: <602614.rc5016168213@nixpkgs.nixlore.dev>
References: <602614@nixpkgs.nixlore.dev> <602614.rc5016168213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602614#discussion_r5033686544
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -581,6 +581,7 @@ in
>            Type = "dbus";
>            ExecStart = "${cfg.package}/sbin/avahi-daemon --syslog -f ${avahiDaemonConf} ${lib.optionalString cfg.debug "--debug"}";
>            ConfigurationDirectory = "avahi/services";
> +          ReadWritePaths = [ "/run/avahi-daemon" ];

Ah, it drops it's pid in there and the UDS comes in through socket activation.

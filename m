From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] create_ap: init at 0.4.6
Date: Sat, 26 Jan 2019 19:22:14 +0000
Message-ID: <54000.rc251209822@nixpkgs.nixlore.dev>
In-Reply-To: <54000.rc250378843@nixpkgs.nixlore.dev>
References: <54000@nixpkgs.nixlore.dev> <54000.rc250378843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54000#discussion_r251209822
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/create_ap.nix b/nixos/modules/services/networking/create_ap.nix
> @@ -0,0 +1,141 @@
> [...]
> +                  "sys-subsystem-net-devices-${cfg.internet-iface}.device" ];
> +      serviceConfig = {
> +        Type="simple";
> +        KillSignal="SIGINT";
> +        Restart="on-failure";
> +        RestartSec=5;
> +        ExecStart = "${pkgs.create_ap}/bin/create_ap --config ${configFile}";
> +      };

Ah I see, in this case I think root is fine, but the security related systemd settings would be very much appreciated (`ProtectSystem`, `ProtectHome` and the `Private*` settings, see `man systemd.exec`).

If patching is simple and it works pretty much out of the box with non-root, then that would be even better. We're trying not to have services run as root in general after all, see https://github.com/NixOS/nixpkgs/issues/41092

What do you think would be better?

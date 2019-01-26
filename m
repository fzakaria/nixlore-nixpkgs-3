From: "klntsky" <klntsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] create_ap: init at 0.4.6
Date: Sat, 26 Jan 2019 19:50:08 +0000
Message-ID: <54000.rc251210630@nixpkgs.nixlore.dev>
In-Reply-To: <54000.rc250378843@nixpkgs.nixlore.dev>
References: <54000@nixpkgs.nixlore.dev> <54000.rc250378843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54000#discussion_r251210630
X-GitHub-Login: klntsky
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

> We're trying not to have services run as root in general after all

I'm all for this and I am sure that it is possible - it's just that I have had not enough experience with systemd to get it working right now.

Please wait until I finally figure out how to set it up with `DynamicUser` on.

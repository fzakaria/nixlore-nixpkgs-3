From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] create_ap: init at 0.4.6
Date: Wed, 23 Jan 2019 21:27:53 +0000
Message-ID: <54000.rc250378843@nixpkgs.nixlore.dev>
In-Reply-To: <54000.patch.53a238770d9c@nixpkgs.nixlore.dev>
References: <54000@nixpkgs.nixlore.dev> <54000.patch.53a238770d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54000#discussion_r250378843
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

Try using the `DynamicUser` systemd option and maybe some others regarding privileges (`man systemd.exec`) to be able to run this without `root` privileges.

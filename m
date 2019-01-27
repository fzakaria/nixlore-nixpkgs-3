From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] create_ap: init at 0.4.6
Date: Sun, 27 Jan 2019 16:39:37 +0000
Message-ID: <54000.rc251244625@nixpkgs.nixlore.dev>
In-Reply-To: <54000.patch.53a238770d9c@nixpkgs.nixlore.dev>
References: <54000@nixpkgs.nixlore.dev> <54000.patch.53a238770d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54000#discussion_r251244625
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/create_ap.nix b/nixos/modules/services/networking/create_ap.nix
> @@ -0,0 +1,159 @@
> [...]
> +      bindsTo = [ "sys-subsystem-net-devices-${cfg.wifi-iface}.device"
> +                  "sys-subsystem-net-devices-${cfg.internet-iface}.device" ];
> +      serviceConfig = {
> +        KillSignal = "SIGINT";
> +        Restart = "on-failure";
> +        RestartSec = 5;
> +        DynamicUser = true;
> +        ProtectSystem = true;

`ProtectSystem` also supports the values `"full"` and `"strict"` which are even more limiting than `true` btw, not sure if they work for this

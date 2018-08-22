From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix hostapd's place in systemd dependency tree.
Date: Wed, 22 Aug 2018 11:44:33 +0000
Message-ID: <45464.rc211923334@nixpkgs.nixlore.dev>
In-Reply-To: <45464.rc211922711@nixpkgs.nixlore.dev>
References: <45464@nixpkgs.nixlore.dev> <45464.rc211922711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45464#discussion_r211923334
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
> @@ -157,9 +157,8 @@ in
>        { description = "hostapd wireless AP";
>  
>          path = [ pkgs.hostapd ];
> -        wantedBy = [ "network.target" ];
> -
> -        after = [ "${cfg.interface}-cfg.service" "nat.service" "bind.service" "dhcpd.service" "sys-subsystem-net-devices-${cfg.interface}.device" ];
> +        after = [ "sys-subsystem-net-devices-${cfg.interface}.device" ];
> +        requiredBy = [ "network-link-${cfg.interface}.service" ];

Arch does `After=network.target`, but I guess they just cannot add more specific requirements because they don't know which interface will be used.

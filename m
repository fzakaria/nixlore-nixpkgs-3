From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: Use rndc to control the daemon
Date: Sun, 18 Jun 2017 06:58:25 +0000
Message-ID: <26675.rc122583420@nixpkgs.nixlore.dev>
In-Reply-To: <26675.patch.13d026e219c2@nixpkgs.nixlore.dev>
References: <26675@nixpkgs.nixlore.dev> <26675.patch.13d026e219c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26675#discussion_r122583420
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -151,11 +156,19 @@ in
> [...]
>          ${pkgs.coreutils}/bin/mkdir -p /var/run/named
>          chown ${bindUser} /var/run/named
>        '';
>  
> -      script = "${pkgs.bind.out}/sbin/named -u ${bindUser} ${optionalString cfg.ipv4Only "-4"} -c ${cfg.configFile} -f";
> +      script  = "${pkgs.bind.out}/sbin/named -u ${bindUser} ${optionalString cfg.ipv4Only "-4"} -c ${cfg.configFile} -f";
> +      reload  = "${pkgs.bind.out}/sbin/rndc -k '/etc/bind/rndc.key' reload";
> +      preStop = "${pkgs.bind.out}/sbin/rndc -k '/etc/bind/rndc.key' stop";

What advantage do we get with this line? Is the `SIGTERM` signal not enough?

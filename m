From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: Use rndc to control the daemon
Date: Sun, 18 Jun 2017 11:42:28 +0000
Message-ID: <26675.rc122588889@nixpkgs.nixlore.dev>
In-Reply-To: <26675.rc122583377@nixpkgs.nixlore.dev>
References: <26675@nixpkgs.nixlore.dev> <26675.rc122583377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26675#discussion_r122588889
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -151,11 +156,19 @@ in
> [...]
> +
>          ${pkgs.coreutils}/bin/mkdir -p /var/run/named
>          chown ${bindUser} /var/run/named
>        '';
>  
> -      script = "${pkgs.bind.out}/sbin/named -u ${bindUser} ${optionalString cfg.ipv4Only "-4"} -c ${cfg.configFile} -f";
> +      script  = "${pkgs.bind.out}/sbin/named -u ${bindUser} ${optionalString cfg.ipv4Only "-4"} -c ${cfg.configFile} -f";
> +      reload  = "${pkgs.bind.out}/sbin/rndc -k '/etc/bind/rndc.key' reload";

`man named` says that

> In routine operation, signals should not be used to control the nameserver; rndc should be used instead.

So, basically, signals _will_ work, but they are not _the right_ way of getting things done. As far as I understand the plan is to get rid of signals eventually (which is impossible, of course).

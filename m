From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: Use rndc to control the daemon
Date: Sun, 18 Jun 2017 11:46:05 +0000
Message-ID: <26675.rc122588958@nixpkgs.nixlore.dev>
In-Reply-To: <26675.rc122583442@nixpkgs.nixlore.dev>
References: <26675@nixpkgs.nixlore.dev> <26675.rc122583442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26675#discussion_r122588958
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
> @@ -151,11 +156,19 @@ in
> [...]
> +        fi
> +
>          ${pkgs.coreutils}/bin/mkdir -p /var/run/named
>          chown ${bindUser} /var/run/named
>        '';
>  
> -      script = "${pkgs.bind.out}/sbin/named -u ${bindUser} ${optionalString cfg.ipv4Only "-4"} -c ${cfg.configFile} -f";
> +      script  = "${pkgs.bind.out}/sbin/named -u ${bindUser} ${optionalString cfg.ipv4Only "-4"} -c ${cfg.configFile} -f";

Yes, I agree. I have no idea why so many services use `script` instead of `ExecStart` for single line commands. I just did not feel like I was the one to change that. But if you insist, I can :).

From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Fri, 16 Dec 2016 11:40:33 +0000
Message-ID: <21150.rc92797810@nixpkgs.nixlore.dev>
In-Reply-To: <21150.patch.c438b8187f33@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev> <21150.patch.c438b8187f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#discussion_r92797810
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/nscd.nix b/nixos/modules/services/system/nscd.nix
> @@ -65,10 +61,14 @@ in
> [...]
> +          config.environment.etc.hosts.source
> +          config.environment.etc."nsswitch.conf".source
> +          confFile
> +        ];
>  
>          serviceConfig =
> -          { ExecStart = "@${pkgs.glibc.bin}/sbin/nscd nscd -f ${cfg.confFile}";
> +          { ExecStart = "@${pkgs.glibc.bin}/sbin/nscd nscd -f ${confFile}";

We can now just omit `-f` because `/etc/nscd.conf` is the default path.

From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Mon, 01 Jul 2019 11:22:40 +0000
Message-ID: <63863.rc298996690@nixpkgs.nixlore.dev>
In-Reply-To: <63863.rc298817370@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.rc298817370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r298996690
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -0,0 +1,119 @@
> [...]
> +      preStart = ''
> +        mkdir -p /var/lib/yggdrasil/
> +        chmod 700 /var/lib/yggdrasil
> +        chown -R root:root /var/lib/yggdrasil
> +        '' + (if (cfg.configFile == null) then ''
> +           ${cfg.package}/bin/yggdrasil -genconf > /var/lib/yggdrasil/yggdrasil.conf
> +        '' else ''
> +          ${cfg.package}/bin/yggdrasil -normaliseconf -useconffile \

I understand now. Thanks for explaining.

You might consider if `RuntimeDirectory` is a better place to write the config file to because the contents of that directory are cleaned up after the services stops.

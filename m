From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Fri, 05 Jul 2019 16:07:36 +0000
Message-ID: <63863.rc300736844@nixpkgs.nixlore.dev>
In-Reply-To: <63863.rc298817370@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.rc298817370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r300736844
X-GitHub-Login: gazally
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

The config file is now written to `RuntimeDirectory` and accessed from `/etc` via a symlink.

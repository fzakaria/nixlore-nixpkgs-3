From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Thu, 27 Jun 2019 17:58:07 +0000
Message-ID: <63863.rc298299572@nixpkgs.nixlore.dev>
In-Reply-To: <63863.patch.0092074cf650@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.patch.0092074cf650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r298299572
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -0,0 +1,119 @@
> [...]
> +           ${cfg.package}/bin/yggdrasil -genconf > /var/lib/yggdrasil/yggdrasil.conf
> +        '' else ''
> +          ${cfg.package}/bin/yggdrasil -normaliseconf -useconffile \
> +            ${cfg.configFile}  > /var/lib/yggdrasil/yggdrasil.conf
> +        '');
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/yggdrasil -useconffile /var/lib/yggdrasil/yggdrasil.conf";
> +        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";

In packages pkgs. is normally not referenced via pkgs. instead we import the needed dependency directly.
So in this case, we would remove the pkgs from the arguments in line 1 and change it to coretutils

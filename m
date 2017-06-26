From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen_4_8: init at 4.8.1
Date: Mon, 26 Jun 2017 21:40:33 +0000
Message-ID: <26492.rc124129295@nixpkgs.nixlore.dev>
In-Reply-To: <26492.rc124124448@nixpkgs.nixlore.dev>
References: <26492@nixpkgs.nixlore.dev> <26492.rc124124448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26492#discussion_r124129295
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -267,26 +267,36 @@ in
> [...]
>          grep -q control_d /proc/xen/capabilities
>          '';
> -      serviceConfig.ExecStart = ''
> -        ${cfg.stored}${optionalString cfg.trace " -T /var/log/xen/xenstored-trace.log"} --no-fork
> -        '';
> +      serviceConfig = if cfg.package.version < "4.8" then
> +	{ ExecStart = ''
> +	    ${cfg.stored}${optionalString cfg.trace " -T /var/log/xen/xenstored-trace.log"} --no-fork

The code that you are referring to has been carried over from the service that was created for xen 4.5 (or earlier). An argument for keeping it is to try to minimise the change. If you insist, then I can remove it, but otherwise we may keep it as is and drop it when we drop xen 4.5.

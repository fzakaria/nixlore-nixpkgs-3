From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen_4_8: init at 4.8.1
Date: Mon, 26 Jun 2017 21:48:45 +0000
Message-ID: <26492.rc124130911@nixpkgs.nixlore.dev>
In-Reply-To: <26492.rc124124448@nixpkgs.nixlore.dev>
References: <26492@nixpkgs.nixlore.dev> <26492.rc124124448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26492#discussion_r124130911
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

Looking at the rest of the module, `/var/log/xen` seems to be hardcoded in a lot of other places. If you want to get rid of it, then I suggest to do it with a separate PR.

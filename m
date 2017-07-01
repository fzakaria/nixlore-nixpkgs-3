From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xen_4_8: init at 4.8.1
Date: Sat, 01 Jul 2017 17:44:52 +0000
Message-ID: <26492.rc125166099@nixpkgs.nixlore.dev>
In-Reply-To: <26492.rc124124852@nixpkgs.nixlore.dev>
References: <26492@nixpkgs.nixlore.dev> <26492.rc124124852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26492#discussion_r125166099
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -306,14 +316,17 @@ in
> [...]
>          ${optionalString cfg.trace "mkdir -p /var/log/xen"}
>          grep -q control_d /proc/xen/capabilities
>          '';
>        serviceConfig = {
>          ExecStart = ''
> -          ${cfg.package}/bin/xenconsoled${optionalString cfg.trace " --log=all --log-dir=/var/log/xen"}
> +          ${cfg.package}/bin/xenconsoled\
> +            ${optionalString ((cfg.package.version >= "4.8")) " -i"}\

Yes, just to make sure people don't make search and replace errors.

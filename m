From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Fri, 07 Jun 2019 08:54:18 +0000
Message-ID: <61312.rc291505773@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r291505773
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
> @@ -0,0 +1,301 @@
> [...]
> +    environment.etc."tsm-client/cli.dsm.sys".text = dsmSysText;
> +    services.tsmClient.servers = lib.modules.mkIf (cfgSvc.servername!=null) {
> +      "${cfgSvc.servername}".passwdDir =
> +        lib.modules.mkDefault "/var/lib/tsm-backup/password";
> +    };
> +    systemd.services.tsm-backup = lib.modules.mkIf (cfgSvc.servername!=null) {
> +      description = "IBM Spectrum Protect (Tivoli Storage Manager) Backup";
> +      environment.DSM_CONFIG =

Not needed with wrapped binaries. Also, please add a config option for writing a `dsm.opt`. I specify more options than the servername in there. In this implementation, I couldn't communicate this.

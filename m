From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Thu, 16 May 2019 08:51:21 +0000
Message-ID: <61312.rc284602754@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r284602754
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
> @@ -0,0 +1,151 @@
> [...]
> +    services.tsmBackup.includeExclude = options.services.tsmBackup.includeExclude.default;
> +    environment.systemPackages = [ pkgs.tsm-client ];
> +    environment.etc."tsm-client/cli.dsm.sys".text = dsmSysText;
> +    systemd.services.tsm-systembackup = rec {
> +      description = "IBM Spectrum Protect (Tivoli Storage Manager) System Backup";
> +      environment.DSM_CONFIG = "/dev/null";
> +      # TSM needs a HOME dir to store certificates.
> +      environment.HOME = "/var/lib/${serviceConfig.StateDirectory}/home";

`serviceConfig` isn't defined here - just hardcode it to `/var/lib/tsm-client/home`, or even better, `/var/lib/tsm-client`, if there's no reason to put it inside another subfolder.

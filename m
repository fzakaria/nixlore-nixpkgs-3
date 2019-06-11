From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 11 Jun 2019 17:07:37 +0000
Message-ID: <61312.rc292565722@nixpkgs.nixlore.dev>
In-Reply-To: <61312.rc291505066@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.rc291505066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r292565722
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
> @@ -0,0 +1,301 @@
> [...]
> +    };
> +    systemd.services.tsm-backup = lib.modules.mkIf (cfgSvc.servername!=null) {
> +      description = "IBM Spectrum Protect (Tivoli Storage Manager) Backup";
> +      environment.DSM_CONFIG =
> +        pkgs.writeText "dsm.opt" "servername  ${cfgSvc.servername}";
> +      # DSM_LOG needs a trailing slash to have it treated as a directory.
> +      # `/var/log` would be littered with TSM log files otherwise.
> +      environment.DSM_LOG = "/var/log/tsm-backup/";

This is intentional as that directory serves as `$HOME` and password storage for the system backup configured with `services.tsmClient.service` only. Other uses (and users) of the `tsm-client` package likely use different directories, for lack of access rights or other reasons. The name `/var/{lib,log}/tsm-client` might suggest that *all* log files of the TSM client are in `/var/log/tsm-client`, which isn't the case. Note that this also concerns the name of the systemd service.

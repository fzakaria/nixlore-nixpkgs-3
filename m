From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Fri, 07 Jun 2019 08:52:16 +0000
Message-ID: <61312.rc291505066@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r291505066
X-GitHub-Login: spacefrogg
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

Why `tsm-backup` now? Paths used to be named `tsm-client`. Consider renaming for consistency. And, not needed with wrapped binaries.

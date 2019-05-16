From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Thu, 16 May 2019 08:58:01 +0000
Message-ID: <61312.rc284605498@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r284605498
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
> @@ -0,0 +1,151 @@
> [...]
> +    environment.systemPackages = [ pkgs.tsm-client ];
> +    environment.etc."tsm-client/cli.dsm.sys".text = dsmSysText;
> +    systemd.services.tsm-systembackup = rec {
> +      description = "IBM Spectrum Protect (Tivoli Storage Manager) System Backup";
> +      environment.DSM_CONFIG = "/dev/null";
> +      # TSM needs a HOME dir to store certificates.
> +      environment.HOME = "/var/lib/${serviceConfig.StateDirectory}/home";
> +      serviceConfig.ExecStartPre = "${pkgs.coreutils}/bin/mkdir --parents $HOME";

This can be accomplished by either setting HOME to `/var/lib/tsm-client` as suggested above, or by setting `serviceConfig.StateDirectory = "tsm-client tsm-client/home";`.

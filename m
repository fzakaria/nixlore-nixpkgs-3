From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 14 May 2019 20:26:19 +0000
Message-ID: <61312.rc283985051@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r283985051
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +  config = lib.modules.mkIf cfg.enable {
> +    assertions = lib.lists.singleton assertion;
> +    services.tsmBackup.includeExclude =
> +      options.services.tsmBackup.includeExclude.default;
> +    environment.systemPackages = [ tsmPkg ];
> +    environment.etc."${etcDir}/cli.dsm.sys".text = dsmSysText;
> +    systemd.services.tsm-systembackup = service;

please inline the service here

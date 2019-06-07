From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Fri, 07 Jun 2019 08:51:16 +0000
Message-ID: <61312.rc291504685@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r291504685
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
> @@ -0,0 +1,301 @@
> [...]
> +{
> +
> +  inherit options;
> +
> +  config = lib.modules.mkIf cfg.enable {
> +    inherit assertions;
> +    environment.systemPackages = [ pkgs.tsm-client ];
> +    environment.etc."tsm-client/cli.dsm.sys".text = dsmSysText;

Is `/etc/tms-client` official now? In TSM 7 it used to be `/etc/dsm`.

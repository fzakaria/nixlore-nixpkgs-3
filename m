From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Tue, 11 Jun 2019 17:05:43 +0000
Message-ID: <61312.rc292564898@nixpkgs.nixlore.dev>
In-Reply-To: <61312.rc291504685@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.rc291504685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r292564898
X-GitHub-Login: Yarny0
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

No, probably not. I'm not sure if IBM wants the file in `/etc` at all, since the documentation rather states it to be placed in `DSM_DIR` or in the "installation directory" (https://www.ibm.com/support/knowledgecenter/SSEQVQ_8.1.6/client/t_cfg_crtmodoptunix.html, also for TSM 7: https://www.ibm.com/support/knowledgecenter/SSGSG7_7.1.8/client/t_cfg_crtmodoptunix.html). Do you have any IBM documentation that points to `/etc/dsm`? We can use `/etc/dsm` if that is an established name amongst TSM users, otherwise I would consider `/etc/tsm-client` to be more descriptive. Googling for "/etc/dsm" didn't give me anything conclusive, so I'm not sure about that.

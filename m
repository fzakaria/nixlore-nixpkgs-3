From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Fri, 16 Mar 2018 07:47:09 +0000
Message-ID: <36927.rc175016005@nixpkgs.nixlore.dev>
In-Reply-To: <36927.rc174978387@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev> <36927.rc174978387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#discussion_r175016005
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -0,0 +1,510 @@
> [...]
> +        ''
> +          cd "${config.users.users.${cfg.user}.home}"                                                                                                         
> +          ${install} -d .config/borg
> +          ${install} -d .cache/borg
> +        '' + optionalString (isPath cfg.repo) ''                                                                                                              
> +          ${install} -d ${escapeShellArg cfg.repo}
> +        ''
> +      ));

Looks fine to me.

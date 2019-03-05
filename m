From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Tue, 05 Mar 2019 00:51:26 +0000
Message-ID: <56255.rc262307012@nixpkgs.nixlore.dev>
In-Reply-To: <56255.patch.2a413da57efc@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev> <56255.patch.2a413da57efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r262307012
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -372,10 +372,10 @@ in
> [...]
>          default = ''
> -          test -d ${cfg.stateDir}/logs || mkdir -m 750 -p ${cfg.stateDir}/logs  
> -          test `stat -c %a ${cfg.stateDir}` = "750" || chmod 750 ${cfg.stateDir}
> -          test `stat -c %a ${cfg.stateDir}/logs` = "750" || chmod 750 ${cfg.stateDir}/logs
> -          chown -R ${cfg.user}:${cfg.group} ${cfg.stateDir}
> +          test -d '${cfg.stateDir}/logs' || mkdir -p -m 750 '${cfg.stateDir}/logs'
> +          test `stat -c %a '${cfg.stateDir}'` = "750" || chmod 750 '${cfg.stateDir}'
> +          test `stat -c %a '${cfg.stateDir}/logs'` = "750" || chmod 750 '${cfg.stateDir}/logs'

wonder why `test` is required here. `chmod` and `mkdir -p` are idempotent, no?

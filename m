From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gitolite: Make directory readable for the group
Date: Sun, 04 Aug 2019 09:47:44 +0000
Message-ID: <63668.rc310379269@nixpkgs.nixlore.dev>
In-Reply-To: <63668.rc310343519@nixpkgs.nixlore.dev>
References: <63668@nixpkgs.nixlore.dev> <63668.rc310343519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63668#discussion_r310379269
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitolite.nix b/nixos/modules/services/misc/gitolite.nix
> @@ -143,21 +143,37 @@ in
> [...]
>        useDefaultShell = true;
>      };
>      users.groups."${cfg.group}".gid = config.ids.gids.gitolite;
>  
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.dataDir}' 0750 ${cfg.user} ${cfg.group} - -"
> +      "d '${cfg.dataDir}'/.gitolite - ${cfg.user} ${cfg.group} - -"
> +      "d '${cfg.dataDir}'/.gitolite/logs - ${cfg.user} ${cfg.group} - -"

ok thanks. I would have liked to try this on my server but a bit tight on time. Looks good so let's merge.

From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gitolite: Make directory readable for the group
Date: Sat, 03 Aug 2019 08:01:59 +0000
Message-ID: <63668.rc310343519@nixpkgs.nixlore.dev>
In-Reply-To: <63668.patch.4aea5c34abf8@nixpkgs.nixlore.dev>
References: <63668@nixpkgs.nixlore.dev> <63668.patch.4aea5c34abf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63668#discussion_r310343519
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

why using hidden files there ?

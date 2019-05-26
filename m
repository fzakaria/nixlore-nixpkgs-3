From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Sun, 26 May 2019 09:37:15 +0000
Message-ID: <56265.rc287589990@nixpkgs.nixlore.dev>
In-Reply-To: <56265.patch.74b34535fc57@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev> <56265.patch.74b34535fc57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r287589990
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gollum.nix b/nixos/modules/services/misc/gollum.nix
> @@ -86,7 +90,6 @@ in
>            groupName = config.users.groups.gollum.name;
>          in ''
>          # All of this is safe to be run on an existing repo
> -        mkdir -p ${cfg.stateDir}
>          git init ${cfg.stateDir}
>          chmod 755 ${cfg.stateDir}
>          chown -R ${userName}:${groupName} ${cfg.stateDir}

We can drop the `chmod` and `chown` lines here (especially the `chown` wouldn't work anyway without elevated privileges) as they are already covered with the `tmpfiles` rule.

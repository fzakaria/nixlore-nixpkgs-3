From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Sun, 26 May 2019 11:21:35 +0000
Message-ID: <56265.rc287593407@nixpkgs.nixlore.dev>
In-Reply-To: <56265.rc287589990@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev> <56265.rc287589990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#discussion_r287593407
X-GitHub-Login: aanderse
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

Thank you @primeos! I'll mark `gollum` as reviewed :tada:

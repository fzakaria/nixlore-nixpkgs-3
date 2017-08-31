From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update nexus
Date: Thu, 31 Aug 2017 21:40:02 +0000
Message-ID: <28797.rc136455723@nixpkgs.nixlore.dev>
In-Reply-To: <28797.patch.b66fe76843a1@nixpkgs.nixlore.dev>
References: <28797@nixpkgs.nixlore.dev> <28797.patch.b66fe76843a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28797#discussion_r136455723
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nexus.nix b/nixos/modules/services/web-apps/nexus.nix
> @@ -0,0 +1,100 @@
> [...]
> +      };
> +
> +      preStart = ''
> +        mkdir -p ${cfg.home}/nexus3/etc
> +
> +        ln -sf ${cfg.home} /run/sonatype-work
> +
> +        chown -R ${cfg.user} ${cfg.home}

Won't make much of a difference but should the chown also take into account the group?

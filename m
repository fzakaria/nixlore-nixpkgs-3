From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix: GlusterFS python tools all have import errors
Date: Fri, 19 May 2017 14:32:19 +0000
Message-ID: <25709.rc117494666@nixpkgs.nixlore.dev>
In-Reply-To: <25709.patch.ff4eb1eaa669@nixpkgs.nixlore.dev>
References: <25709@nixpkgs.nixlore.dev> <25709.patch.ff4eb1eaa669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25709#discussion_r117494666
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
> @@ -52,6 +52,8 @@ in
>  
>        preStart = ''
>          install -m 0755 -d /var/log/glusterfs
> +        mkdir -p /var/lib/glusterd/hooks/
> +        ${rsync}/bin/rsync -a ${glusterfs}/var/lib/glusterd/hooks/ /var/lib/glusterd/hooks/

Why copy them and not link to them in the store?

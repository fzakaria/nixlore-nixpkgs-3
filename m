From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] tree-wide: nixos: /var/run -> /run
Date: Wed, 12 Dec 2018 19:03:41 +0000
Message-ID: <51918.rc241145018@nixpkgs.nixlore.dev>
In-Reply-To: <51918@nixpkgs.nixlore.dev>
References: <51918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51918#discussion_r241145018
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
> @@ -85,15 +85,15 @@ install -m 0755 -d /var/{log,lib,db} /nix/var /etc/nixos/ \
> [...]
>  rm -f /etc/{group,passwd,shadow}.lock
>  
>  
>  # Also get rid of temporary GC roots.
>  rm -rf /nix/var/nix/gcroots/tmp /nix/var/nix/temproots
>  
>  
> -# For backwards compatibility, symlink /var/run to /run, and /var/lock

This comment should be left as is

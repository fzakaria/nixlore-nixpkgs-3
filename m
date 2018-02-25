From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers: automatically use user namespaces on supporting systems
Date: Sun, 25 Feb 2018 18:04:54 +0000
Message-ID: <28425.rc170461076@nixpkgs.nixlore.dev>
In-Reply-To: <28425.rc135383269@nixpkgs.nixlore.dev>
References: <28425@nixpkgs.nixlore.dev> <28425.rc135383269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28425#discussion_r170461076
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -123,7 +123,7 @@ let
>        EXIT_ON_REBOOT=1 \
>        exec ${config.systemd.package}/bin/systemd-nspawn \
>          --keep-unit \
> -        -M "$INSTANCE" -D "$root" $extraFlags \
> +        -M "$INSTANCE" -D "$root" -U $extraFlags \

User namespaces are unlikely to work for all applications. For instance, bind-mounting a host data directory into a user-namespaced container may lead to ownership and permission issues. I prefer to use user namespaces on a case-by-case basis. #35541 proposes an extraFlags option to pass additional flags like `-U` to systemd-nspawn.

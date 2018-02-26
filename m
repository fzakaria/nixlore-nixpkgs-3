From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers: automatically use user namespaces on supporting systems
Date: Mon, 26 Feb 2018 19:35:32 +0000
Message-ID: <28425.rc170709639@nixpkgs.nixlore.dev>
In-Reply-To: <28425.rc135383269@nixpkgs.nixlore.dev>
References: <28425@nixpkgs.nixlore.dev> <28425.rc135383269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28425#discussion_r170709639
X-GitHub-Login: Mic92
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

systemd-nspawn does not even start for me at the moment. An upstream patch is required.

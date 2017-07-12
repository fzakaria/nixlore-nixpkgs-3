From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Installer changes
Date: Wed, 12 Jul 2017 21:24:54 +0000
Message-ID: <27342.rc127076149@nixpkgs.nixlore.dev>
In-Reply-To: <27342.patch.77ce02201e1b@nixpkgs.nixlore.dev>
References: <27342@nixpkgs.nixlore.dev> <27342.patch.77ce02201e1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27342#discussion_r127076149
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
> @@ -140,7 +140,7 @@ channel_closure="$tmpdir/channel.closure"
>  nix-store --export $channel_root > $channel_closure
>  
>  # Populate the target root directory with the basics
> -@prepare_root@/bin/nixos-prepare-root $mountPoint $channel_root $system_root @nixClosure@ $system_closure $channel_closure
> +@prepare_root@/bin/nixos-prepare-root "$mountPoint" "$channel_root" "$system_root" @nixClosure@ "$system_closure" "$channel_closure"

While you're adding quotes, you can also add quotes around the first item on the line.

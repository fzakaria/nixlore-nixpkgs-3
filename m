From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs service: add support for TLS communication
Date: Sat, 22 Jul 2017 18:23:34 +0000
Message-ID: <27340.rc128902320@nixpkgs.nixlore.dev>
In-Reply-To: <27340.rc128901788@nixpkgs.nixlore.dev>
References: <27340@nixpkgs.nixlore.dev> <27340.rc128901788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27340#discussion_r128902320
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
> @@ -5,6 +5,22 @@ with lib;
> [...]
> +  tlsCmd = if cfg.enableTLS then
> +  ''
> +    mkdir -p /var/lib/glusterd
> +    touch /var/lib/glusterd/secure-access
> +  ''
> +  else
> +  ''
> +    rm -f /var/lib/glusterd/secure-access

If we don't want to add the keys to the nixstore and don't manipulate the file in `/var/lib/glusterd` then there is actually nothing much this change does. As anyway everything (put keys somewhere, put activation file in `/var`) has to be done outside of nix?

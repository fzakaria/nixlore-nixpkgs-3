From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs service: add support for TLS communication
Date: Sat, 22 Jul 2017 17:59:05 +0000
Message-ID: <27340.rc128901788@nixpkgs.nixlore.dev>
In-Reply-To: <27340.patch.8ed758696c32@nixpkgs.nixlore.dev>
References: <27340@nixpkgs.nixlore.dev> <27340.patch.8ed758696c32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27340#discussion_r128901788
X-GitHub-Login: nh2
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

Deleting stuff in `/var` isn't soething that NixOS modules typically do, this behaviour must definitely be documented in the `description` of `enableTLS` below.

I guess it is OK to do it in this case because glusterfs leaves us no other choice: There's no other way to tell it to turn encryption on or off.

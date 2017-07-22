From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs service: add support for TLS communication
Date: Sat, 22 Jul 2017 18:36:24 +0000
Message-ID: <27340.rc128902590@nixpkgs.nixlore.dev>
In-Reply-To: <27340.rc128901788@nixpkgs.nixlore.dev>
References: <27340@nixpkgs.nixlore.dev> <27340.rc128901788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27340#discussion_r128902590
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

I think you misunderstood me: I think this PR is good, and that deleting `secure-access` here is OK. You just need to document that behaviour in the option `description`.

Also, having the pubkey in the store is OK, it's just the private key that should be a file path instead.

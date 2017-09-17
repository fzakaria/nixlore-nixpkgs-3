From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs service: add support for TLS communication
Date: Sun, 17 Sep 2017 13:49:56 +0000
Message-ID: <27340.rc139310975@nixpkgs.nixlore.dev>
In-Reply-To: <27340.patch.8ed758696c32@nixpkgs.nixlore.dev>
References: <27340@nixpkgs.nixlore.dev> <27340.patch.8ed758696c32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27340#discussion_r139310975
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
> @@ -40,7 +89,14 @@ in
>  
>      services.rpcbind.enable = true;
>  
> +    environment.etc = mkIf (cfg.tlsSettings != null) {
> +      "ssl/glusterfs.pem".source = cfg.tlsSettings.tlsPem;
> +      "ssl/glusterfs.key".source = cfg.tlsSettings.tlsKey;
> +      "ssl/glusterfs.ca".source = cfg.tlsSettings.caCert;

OK, here I'm not quite sure what `source` exactly does.

Does it just point the symlink `/etc/ssl/glusterfs.key -> theGivenPath`? Or does it take a local path to a file, put it into the nix store, and create a symlink `/etc/ssl/glusterfs.key -> /nix/store/thefile`?

The latter would be bad, because that would make the private key world readable in `/nix/store`.

We definitely need the former, so that e.g. in the case of nixops we can obtain a symlink like `/etc/ssl/glusterfs.key -> /var/run/keys/...` where the target directory is the keys directory managed by nixops and not part of the store.

Can anybody shed light on this?

From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs: add service
Date: Mon, 13 Mar 2017 00:08:52 +0000
Message-ID: <22225.rc105573591@nixpkgs.nixlore.dev>
In-Reply-To: <22225.patch.19759cfeab0b@nixpkgs.nixlore.dev>
References: <22225@nixpkgs.nixlore.dev> <22225.patch.19759cfeab0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22225#discussion_r105573591
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
> @@ -0,0 +1,84 @@
> [...]
> +  };
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.glusterfs ];
> +
> +    services.rpcbind.enable = true;

Note `rpcbind` is not necessarily something you want to have running unless you need to use NFS. I filed an issue about this [upstream here](https://bugzilla.redhat.com/show_bug.cgi?id=1426842), hopefully soon the dependency on rpcbind will be removed.

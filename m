From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs: add service
Date: Mon, 13 Mar 2017 08:46:40 +0000
Message-ID: <22225.rc105611205@nixpkgs.nixlore.dev>
In-Reply-To: <22225.rc105573591@nixpkgs.nixlore.dev>
References: <22225@nixpkgs.nixlore.dev> <22225.rc105573591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22225#discussion_r105611205
X-GitHub-Login: bachp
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

Thanks for the input. I think NFS could be added as an option (disabled by default) and this can be used to determine if rpcbind should be started.

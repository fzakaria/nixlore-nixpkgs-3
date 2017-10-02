From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] glusterfs: Glusterfs 3.12 and service cherry-picks
Date: Mon, 02 Oct 2017 12:03:24 +0000
Message-ID: <29952.rc142119974@nixpkgs.nixlore.dev>
In-Reply-To: <29952.rc142042004@nixpkgs.nixlore.dev>
References: <29952@nixpkgs.nixlore.dev> <29952.rc142042004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29952#discussion_r142119974
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
> @@ -104,9 +155,8 @@ in
>  
>        wantedBy = [ "multi-user.target" ];
>  
> -      requires = [ "rpcbind.service" ];
> -      after = [ "rpcbind.service" "network.target" "local-fs.target" ];
> -      before = [ "network-online.target" ];
> +      requires = lib.optional cfg.useRpcbind "rpcbind.service";
> +      after = [ "network.target" "local-fs.target" ] ++ lib.optional cfg.useRpcbind [ "rpcbind.service" ];

Ah good catch, I thought I had fixed that already but the brackets are still there.

Thanks for fixing it!

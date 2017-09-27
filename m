From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] glusterfs service: a few fixes and improvements
Date: Wed, 27 Sep 2017 17:54:16 +0000
Message-ID: <29868.rc141419876@nixpkgs.nixlore.dev>
In-Reply-To: <29868.rc141414190@nixpkgs.nixlore.dev>
References: <29868@nixpkgs.nixlore.dev> <29868.rc141414190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29868#discussion_r141419876
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
> @@ -41,6 +41,18 @@ in
>          default = "INFO";
>        };
>  
> +      useRpcbind = mkOption {
> +        type = types.bool;
> +        description = "Enable use of rpcbind. This is required for Gluster's NFS functionality. You may want to turn it off to reduce the attack surface for DDoS reflection attacks. See https://davelozier.com/glusterfs-and-rpcbind-portmap-ddos-reflection-attacks/ and https://bugzilla.redhat.com/show_bug.cgi?id=1426842 for details.";

@globin Done, also for the other commit.

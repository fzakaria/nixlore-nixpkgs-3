From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs service: add support for TLS communication
Date: Sun, 17 Sep 2017 14:03:08 +0000
Message-ID: <27340.rc139311268@nixpkgs.nixlore.dev>
In-Reply-To: <27340.patch.8ed758696c32@nixpkgs.nixlore.dev>
References: <27340@nixpkgs.nixlore.dev> <27340.patch.8ed758696c32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27340#discussion_r139311268
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
> @@ -70,11 +128,12 @@ in
>          PIDFile="/run/glusterd.pid";
>          LimitNOFILE=65536;
>          ExecStart="${glusterfs}/sbin/glusterd -p /run/glusterd.pid --log-level=${cfg.logLevel} ${toString cfg.extraFlags}";
> -        KillMode="process";
> +        KillMode="control-group";

I would not make this change part of this commit / PR, but do that separately.

I have a branch [nh2-glusterfs-service-improvements](https://github.com/nh2/nixpkgs/tree/nh2-glusterfs-service-improvements) that includes [this commit](https://github.com/nh2/nixpkgs/commit/1cdb0b1d2954b73394a2a17a2b59bdb46360e633) to handle this.

My plan is that after your PR here has landed, we can merge the remaining improvements from my branch, and then do the gluster 3.12 upgrade (#29062).

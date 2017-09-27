From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs service: add support for TLS communication
Date: Wed, 27 Sep 2017 17:26:35 +0000
Message-ID: <27340.rc141412877@nixpkgs.nixlore.dev>
In-Reply-To: <27340.rc139311268@nixpkgs.nixlore.dev>
References: <27340@nixpkgs.nixlore.dev> <27340.rc139311268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27340#discussion_r141412877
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

> My plan is that after your PR here has landed, we can merge the remaining improvements from my branch

I've PR'd the changes here now: https://github.com/NixOS/nixpkgs/pull/29868

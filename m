From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak_cs: added authv4 support and fixed advanced.conf
Date: Wed, 01 Mar 2017 00:47:43 +0000
Message-ID: <23293.rc103588295@nixpkgs.nixlore.dev>
In-Reply-To: <23293.rc103578257@nixpkgs.nixlore.dev>
References: <23293@nixpkgs.nixlore.dev> <23293.rc103578257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23293#discussion_r103588295
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/riak-cs.nix b/nixos/modules/services/databases/riak-cs.nix
> @@ -110,13 +118,6 @@ in
>          '';
>        };
>  
> -      extraAdvancedConfig = mkOption {

It's not needed, because all options except for `key_perm` and `cert_perm` can be covered in the other configuration file (`riak-cs.conf`). The `advanced.conf` was a relic from Riak CS 1.x (mentioned in their docs) and is currently being replaced by `riak-cs.conf`. The only options that `riak-cs.conf` can't cover are the ones implemented in the options provided here and `key_perm` and `cert_perm`. `key_perm` and `cert_perm` are coming in another PR.

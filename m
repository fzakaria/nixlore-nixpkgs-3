From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak_cs: added authv4 support and fixed advanced.conf
Date: Wed, 01 Mar 2017 00:49:48 +0000
Message-ID: <23293.rc103588564@nixpkgs.nixlore.dev>
In-Reply-To: <23293.rc103578257@nixpkgs.nixlore.dev>
References: <23293@nixpkgs.nixlore.dev> <23293.rc103578257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23293#discussion_r103588564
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

Furthermore, `advanced.conf` can be a liability to breaking the package functionality: a malformed `advanced.conf` will prevent the package from booting.

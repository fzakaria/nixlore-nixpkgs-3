From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/ceph: Add a service module that enables the configuration of ceph through nixos
Date: Thu, 22 Feb 2018 06:05:19 +0000
Message-ID: <35299.rc169861927@nixpkgs.nixlore.dev>
In-Reply-To: <35299.patch.8b089f83109b@nixpkgs.nixlore.dev>
References: <35299@nixpkgs.nixlore.dev> <35299.patch.8b089f83109b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35299#discussion_r169861927
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
> @@ -0,0 +1,362 @@
> [...]
> +          node0, node1, node2 
> +        '';
> +        description = ''
> +          List of hosts that will be used as monitors at startup.
> +        '';
> +      };
> +
> +      monHost = mkOption {

They are used when generating the ceph.conf down at L310. More or less all options except the daemons option are used to create the ceph.conf.
Main reason for singling out the global options and giving them "proper" variable names instead of relying on extraConfig is that they are global option, in the global section in the ceph.conf and thus unlike most other config options, they are the options most likely to be set to other than the default values (i.e. fsid must be set for example).

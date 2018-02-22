From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/ceph: Add a service module that enables the configuration of ceph through nixos
Date: Thu, 22 Feb 2018 06:40:11 +0000
Message-ID: <35299.rc169865905@nixpkgs.nixlore.dev>
In-Reply-To: <35299.patch.8b089f83109b@nixpkgs.nixlore.dev>
References: <35299@nixpkgs.nixlore.dev> <35299.patch.8b089f83109b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35299#discussion_r169865905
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

They aren't used explicitly one by one, the attr set that the config variable results in is handed to toINI and is converted to the INI-style config that ceph uses.

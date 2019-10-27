From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/ceph: Rename old ceph test and add new multi-node test
Date: Sun, 27 Oct 2019 15:44:46 +0000
Message-ID: <72094.rc339349543@nixpkgs.nixlore.dev>
In-Reply-To: <72094.rc339345517@nixpkgs.nixlore.dev>
References: <72094@nixpkgs.nixlore.dev> <72094.rc339345517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72094#discussion_r339349543
X-GitHub-Login: lejonet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ceph-multi-node.nix b/nixos/tests/ceph-multi-node.nix
> @@ -0,0 +1,231 @@
> [...]
> +      monHost = "192.168.1.1";
> +    };
> +  } // daemonConfig;
> +
> +  generateHost = { pkgs, cephConfig, networkConfig, ... }: {
> +    virtualisation = {
> +      memorySize = 1536;
> +      emptyDiskImages = [ 20480 ];

I think its just a "up to" specification. The machines are allowed to use up to 1.5GB RAM, but that could probably be tweaked.
I doubt the machines actually need more than 500-700 MB of RAM.

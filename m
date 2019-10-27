From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/ceph: Rename old ceph test and add new multi-node test
Date: Sun, 27 Oct 2019 14:25:46 +0000
Message-ID: <72094.rc339345517@nixpkgs.nixlore.dev>
In-Reply-To: <72094.patch.47604c7026d0@nixpkgs.nixlore.dev>
References: <72094@nixpkgs.nixlore.dev> <72094.patch.47604c7026d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72094#discussion_r339345517
X-GitHub-Login: srhb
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

Does this actually get allocated up front? That might be a little scary.

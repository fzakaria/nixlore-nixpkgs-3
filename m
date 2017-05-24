From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Wed, 24 May 2017 14:54:30 +0000
Message-ID: <25426.rc118275496@nixpkgs.nixlore.dev>
In-Reply-To: <25426.rc114281152@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev> <25426.rc114281152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#discussion_r118275496
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes.nix b/nixos/modules/services/cluster/kubernetes.nix
> @@ -536,11 +641,29 @@ in {
> [...]
> +      unschedulable = mkOption {
> +        description = "Whether to set node taint to unschedulable=true as it is the case of node that has only master role.";
> +        default = false;
> +        type = types.bool;
> +      };
> +
> +      taints = mkOption {
> +        description = ".";

woops, yes will add

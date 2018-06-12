From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: improvements
Date: Tue, 12 Jun 2018 16:15:10 +0000
Message-ID: <41884.rc194801691@nixpkgs.nixlore.dev>
In-Reply-To: <41884.rc194716248@nixpkgs.nixlore.dev>
References: <41884@nixpkgs.nixlore.dev> <41884.rc194716248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41884#discussion_r194801691
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/default.nix b/nixos/modules/services/cluster/kubernetes/default.nix
> @@ -265,7 +266,7 @@ in {
>            to members of the cluster. This address must be reachable by the rest
>            of the cluster.
>          '';
> -        default = null;
> +        default = cfg.apiserver.bindAddress;

Would `if cfg.apiserver.advertiseAddress != null then cfg.apiserver.advertiseAddress else "127.0.0.1`
work? It seems to be a sane assumption that the kubeconfig is generated for the clusternode itself. If the user needs anything different then she needs to fill in address information manually anyway.

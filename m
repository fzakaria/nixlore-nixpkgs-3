From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: improvements
Date: Tue, 12 Jun 2018 12:22:27 +0000
Message-ID: <41884.rc194716248@nixpkgs.nixlore.dev>
In-Reply-To: <41884.patch.8d7ea96a13ab@nixpkgs.nixlore.dev>
References: <41884@nixpkgs.nixlore.dev> <41884.patch.8d7ea96a13ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41884#discussion_r194716248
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

I wonder what happens if "0.0.0.0" is advertised. Does that make sense to be the default?

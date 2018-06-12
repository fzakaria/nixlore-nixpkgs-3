From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: improvements
Date: Tue, 12 Jun 2018 20:57:01 +0000
Message-ID: <41884.rc194886362@nixpkgs.nixlore.dev>
In-Reply-To: <41884.rc194716248@nixpkgs.nixlore.dev>
References: <41884@nixpkgs.nixlore.dev> <41884.rc194716248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41884#discussion_r194886362
X-GitHub-Login: johanot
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

Reminds me that, we better put some work into deprecating those insecure ports... Support for them might be completely gone in v1.11.. Well... Next PR.

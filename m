From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: improvements
Date: Tue, 12 Jun 2018 12:54:11 +0000
Message-ID: <41884.rc194725837@nixpkgs.nixlore.dev>
In-Reply-To: <41884.rc194716248@nixpkgs.nixlore.dev>
References: <41884@nixpkgs.nixlore.dev> <41884.rc194716248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41884#discussion_r194725837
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

I thought about that myself, however I think it is the correct way to go about it, since this is what the apiserver falls back to itself, according to the docs: https://kubernetes.io/docs/reference/command-line-tools-reference/kube-apiserver/ . 

```
--advertise-address ip

   The IP address on which to advertise the apiserver to members of the cluster. 
   This address must be reachable by the rest of the cluster.
   If blank, the --bind-address will be used. 
   If --bind-address is unspecified, the host's default interface will be used.
```

... but perhaps it's better to let the apiserver itself to the fallback through 1. bind-address, 2. host-address. Thus making it default = null and implementing with `optionalString cfg.advertiseAddress --advertise-address cfg.advertiseAddress`. Then however, we would need to **not** use cfg.advertiseAddress in the kubelet config.

.. a third option is therefore, don't set any default value for the advertiseAddress and require it to be configured? This is the best alternative I can think of.

Of course all of this boils down to: How plug'n'play do we want the module to be?

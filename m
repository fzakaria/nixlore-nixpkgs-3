From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kubernetes: ensure kubelet cert contains a well-formed user
Date: Thu, 27 Jun 2024 11:01:54 +0000
Message-ID: <73139.rc1656937191@nixpkgs.nixlore.dev>
In-Reply-To: <73139.patch.183a7f719073@nixpkgs.nixlore.dev>
References: <73139@nixpkgs.nixlore.dev> <73139.patch.183a7f719073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73139#discussion_r1656937191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
> @@ -6,6 +6,12 @@ let
>    top = config.services.kubernetes;
>    cfg = top.kubelet;
>  
> +  kubeletRbacUser =
> +    if cfg.hostname == "" then
> +      throw "kubelet.hostname must be set. This is probably caused by networking.hostName being empty."

This should be done in an assertion (the module system assertion) and not halt the entire module system.

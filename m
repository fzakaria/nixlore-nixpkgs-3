From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kubernetes: ensure kubelet cert contains a well-formed user
Date: Sun, 10 Nov 2019 16:11:23 +0000
Message-ID: <73139.rc344500575@nixpkgs.nixlore.dev>
In-Reply-To: <73139.patch.183a7f719073@nixpkgs.nixlore.dev>
References: <73139@nixpkgs.nixlore.dev> <73139.patch.183a7f719073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73139#discussion_r344500575
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
> @@ -6,6 +6,12 @@ let
>    top = config.services.kubernetes;
>    cfg = top.kubelet;
>  
> +  kubeletRbacUser =
> +    if top.kubelet.hostname == "" then
> +      throw "kubelet.hostname must be set. This is probably caused by networking.hostName being empty."
> +    else
> +      "system:node:${top.kubelet.hostname}";

```suggestion
      "system:node:${cfg.hostname}";
```

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove usage of isNull
Date: Mon, 29 Apr 2019 07:03:53 +0000
Message-ID: <60406.rc279252488@nixpkgs.nixlore.dev>
In-Reply-To: <60406.patch.786f02f7a456@nixpkgs.nixlore.dev>
References: <60406@nixpkgs.nixlore.dev> <60406.patch.786f02f7a456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60406#discussion_r279252488
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
> @@ -7,9 +7,9 @@ let
>    cfg = top.kubelet;
>  
>    cniConfig =
> -    if cfg.cni.config != [] && !(isNull cfg.cni.configDir) then
> +    if cfg.cni.config != [] && (cfg.cni.configDir != null) then
>        throw "Verbatim CNI-config and CNI configDir cannot both be set."
> -    else if !(isNull cfg.cni.configDir) then
> +    else if (cfg.cni.configDir != null) then

```suggestion
    else if cfg.cni.configDir != null then
```

From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Tue, 05 Mar 2019 09:40:54 +0000
Message-ID: <56789.rc262416854@nixpkgs.nixlore.dev>
In-Reply-To: <56789.patch.8ab50cb239e4@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.patch.8ab50cb239e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r262416854
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/apiserver.nix b/nixos/modules/services/cluster/kubernetes/apiserver.nix
> @@ -421,8 +459,32 @@ in
> [...]
> +    }))
> +    {
> +      systemd.targets.kube-apiserver-online = {
> +        wantedBy = [ "kubernetes.target" ];
> +        before = [ "kubernetes.target" ];
> +      };
>  
> +      systemd.services.kube-apiserver-online = mkIf top.flannel.enable {

Why the mkIf on flannel here? What happens if I disable flannel and go with another CNI? Will dependencies on kube-apiserver-online still work?

From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Tue, 05 Mar 2019 09:55:00 +0000
Message-ID: <56789.rc262422736@nixpkgs.nixlore.dev>
In-Reply-To: <56789.patch.73657b7fcfe8@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.patch.73657b7fcfe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r262422736
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
> @@ -354,5 +405,16 @@ in
>        };
>      })
>  
> +    {
> +      systemd.targets.kubelet = {
> +        wantedBy = [ "node-online.target" ];

Could it be renamed to `kube-node-online.target` ? Just `node-online.target` can be confusing on multi-purpose hosts. Also; I think that `kube-proxy` should be part of this target.

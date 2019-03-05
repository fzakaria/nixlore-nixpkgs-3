From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Tue, 05 Mar 2019 09:48:33 +0000
Message-ID: <56789.rc262419983@nixpkgs.nixlore.dev>
In-Reply-To: <56789.patch.8ab50cb239e4@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.patch.8ab50cb239e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r262419983
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/apiserver.nix b/nixos/modules/services/cluster/kubernetes/apiserver.nix
> @@ -421,8 +459,32 @@ in
> [...]
> +        wantedBy = [ "kubernetes.target" ];
> +        before = [ "kubernetes.target" ];
> +      };
>  
> +      systemd.services.kube-apiserver-online = mkIf top.flannel.enable {
> +        description = "apiserver control plane is online";
> +        wantedBy = [ "kube-apiserver-online.target" ];
> +        after = [ "kube-scheduler.service" "kube-controller-manager.service" ];

I guess, what's confusing me here is, that there is a `kube-apiserver-online.service` *and* a `kube-apiserver-online.target`. I think (maybe, if I understood the intention correctly), the latter should be renamed to `kube-control-plane-online.target`, and that target should contain all the master components: `kube-apiserver`, `kube-controller-manager`, `kube-scheduler`, `kube-addon-manager`.

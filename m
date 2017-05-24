From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Wed, 24 May 2017 15:02:21 +0000
Message-ID: <25426.rc118277689@nixpkgs.nixlore.dev>
In-Reply-To: <25426.rc114282143@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev> <25426.rc114282143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#discussion_r118277689
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes.nix b/nixos/modules/services/cluster/kubernetes.nix
> @@ -599,7 +752,7 @@ in {
>          description = "Kubernetes Kubelet Service";
>          wantedBy = [ "kubernetes.target" ];
>          after = [ "network.target" "docker.service" "kube-apiserver.service" ];
> -        path = with pkgs; [ gitMinimal openssh docker utillinux iproute ethtool thin-provisioning-tools iptables ];
> +        path = with pkgs; [ gitMinimal openssh docker utillinux iproute ethtool thin-provisioning-tools iptables ] ++ cfg.path;

yes, that and also ceph binary for distributed storage solution (rook.io), but that is for the next PR

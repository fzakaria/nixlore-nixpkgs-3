From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: kubernetes update package and module
Date: Thu, 17 Nov 2016 18:35:25 +0000
Message-ID: <19023.rc88516513@nixpkgs.nixlore.dev>
In-Reply-To: <19023.patch.5bc7ae7adb66@nixpkgs.nixlore.dev>
References: <19023@nixpkgs.nixlore.dev> <19023.patch.5bc7ae7adb66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19023#discussion_r88516513
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes.nix b/nixos/modules/services/cluster/kubernetes.nix
> @@ -416,50 +593,118 @@ in {
> [...]
> +      systemd.services.kubelet = {
> +        description = "Kubernetes Kubelet Service";
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "network.target" "docker.service" "kube-apiserver.service" ];
> +        path = with pkgs; [ gitMinimal openssh docker utillinux iproute ethtool thin-provisioning-tools iptables ];
> +        preStart = ''
> +          docker load < ${infraContainer}
> +          rm /opt/cni/bin/* || true

This looks like a hack, wouldn't it be better to set `--cni-bin-dir` to some location containing the plugins? Not sure what's best practice here tough.

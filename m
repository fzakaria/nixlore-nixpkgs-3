From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Wed, 06 Mar 2019 16:22:11 +0000
Message-ID: <56789.rc263020439@nixpkgs.nixlore.dev>
In-Reply-To: <56789.rc262419983@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.rc262419983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r263020439
X-GitHub-Login: calbrecht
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

Renamed in https://github.com/NixOS/nixpkgs/pull/56789/commits/ff91d5818cf4703e01670251096da301cc2c7c54

From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Tue, 05 Mar 2019 09:50:14 +0000
Message-ID: <56789.rc262420683@nixpkgs.nixlore.dev>
In-Reply-To: <56789.patch.ee9dd4386a06@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.patch.ee9dd4386a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r262420683
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/addon-manager.nix b/nixos/modules/services/cluster/kubernetes/addon-manager.nix
> @@ -72,7 +72,7 @@ in
>      systemd.services.kube-addon-manager = {
>        description = "Kubernetes addon manager";
>        wantedBy = [ "kubernetes.target" ];
> -      after = [ "kube-apiserver.service" ];
> +      after = [ "kube-apiserver-online.target" "node-online.target" ];

The addon manager doesn't require `node-online` does it? Isn't it just about submitting something to the apiserver. Whatever is submitted will be scheduled later, when one or more nodes come online.

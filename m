From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Wed, 06 Mar 2019 16:20:36 +0000
Message-ID: <56789.rc263019701@nixpkgs.nixlore.dev>
In-Reply-To: <56789.rc262420683@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.rc262420683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r263019701
X-GitHub-Login: calbrecht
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

It activates now within `kube-control-plane-online.target` https://github.com/NixOS/nixpkgs/pull/56789/commits/ff91d5818cf4703e01670251096da301cc2c7c54#diff-e6ede1705ae680d8146d5db307a2a392R74

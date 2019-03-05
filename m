From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] nixos/kubernetes: stabilize cluster deployment/startup across machines
Date: Tue, 05 Mar 2019 11:26:07 +0000
Message-ID: <56789.rc262456867@nixpkgs.nixlore.dev>
In-Reply-To: <56789.rc262420683@nixpkgs.nixlore.dev>
References: <56789@nixpkgs.nixlore.dev> <56789.rc262420683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56789#discussion_r262456867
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

I mean, the addon-manager cannot do anything if there are no nodes online. Or do i lack the deeper understanding here?

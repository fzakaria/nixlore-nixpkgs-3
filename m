From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Sun, 02 Sep 2018 19:48:11 +0000
Message-ID: <45670.rc214551092@nixpkgs.nixlore.dev>
In-Reply-To: <45670.patch.466beb02143f@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev> <45670.patch.466beb02143f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#discussion_r214551092
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kubernetes/base.nix b/nixos/tests/kubernetes/base.nix
> @@ -42,34 +46,27 @@ let
> [...]
> -                ETCDCTL_CA_FILE = "${certs.worker}/ca.pem";
> -                ETCDCTL_PEERS = "https://etcd.${domain}:2379";
> -              };
> +              environment.systemPackages = [ kubectl ];
>                services.flannel.iface = "eth1";
> -              services.kubernetes.apiserver.advertiseAddress = master.ip;
> +              services.kubernetes = {
> +                featureGates = ["AllAlpha"];

Why this gate?

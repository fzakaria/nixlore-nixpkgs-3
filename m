From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kubernetes: KubeDNS -> CoreDNS
Date: Sun, 04 Nov 2018 19:00:46 +0000
Message-ID: <49516.rc230600807@nixpkgs.nixlore.dev>
In-Reply-To: <49516.rc230595831@nixpkgs.nixlore.dev>
References: <49516@nixpkgs.nixlore.dev> <49516.rc230595831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49516#discussion_r230600807
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/dns.nix b/nixos/modules/services/cluster/kubernetes/dns.nix
> @@ -27,232 +32,227 @@ in {
> [...]
> -        imageName = "k8s.gcr.io/k8s-dns-dnsmasq-nanny-amd64";
> -        imageDigest = "sha256:bbb2a290a568125b3b996028958eb773f33b5b87a6b37bf38a28f8b62dddb3c8";
> -        finalImageTag = version;
> -        sha256 = "1fihml7s2mfwgac51cbqpylkwbivc8nyhgi4vb820s83zvl8a6y1";
> -      };
> +    replicas = mkOption {
> +      description = "Number of DNS pod replicas to deploy in the cluster.";
> +      default = 2;

@steveeJ A one-node cluster will have 2 replicas deployed (by default), but both on the same node. I understand that scaling can be handled by horizontal auto-scalers, but **1)** we don't deploy the horizontal auto-scaler with this module (as of now), and **2)** I prefer multiple replicas not for scaling reasons, but for redundancy reasons. In our production cluster, we cannot tolerate DNS-service downtime due to the failure of a single container (or node). I can accept setting replicas to 1 by default, but in that case we really should set _maxUnavailable: 0_  to ensure that at least 1 DNS pod is always up during rolling-update of the DNS-deployment.

But that would still not ensure redundancy in case of node-failure. In our production cluster we have 12 nodes now, and we want to be able to guarantee zero downtime of the DNS-service, even in the case we have multiple nodes failing. We therefore currently set `replicas = 4`.

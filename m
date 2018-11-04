From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kubernetes: KubeDNS -> CoreDNS
Date: Sun, 04 Nov 2018 16:47:21 +0000
Message-ID: <49516.rc230596146@nixpkgs.nixlore.dev>
In-Reply-To: <49516.rc230595831@nixpkgs.nixlore.dev>
References: <49516@nixpkgs.nixlore.dev> <49516.rc230595831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49516#discussion_r230596146
X-GitHub-Login: steveej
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

Upstream doesn't touch this: https://github.com/kubernetes/kubernetes/blob/v1.12.2/cluster/addons/dns/coredns/coredns.yaml.sed#L85-L88 instead it states it's handled at runtime by horizontal auto-scaling.

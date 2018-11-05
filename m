From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kubernetes: KubeDNS -> CoreDNS
Date: Mon, 05 Nov 2018 13:39:49 +0000
Message-ID: <49516.rc230751698@nixpkgs.nixlore.dev>
In-Reply-To: <49516.rc230596184@nixpkgs.nixlore.dev>
References: <49516@nixpkgs.nixlore.dev> <49516.rc230596184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49516#discussion_r230751698
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/dns.nix b/nixos/modules/services/cluster/kubernetes/dns.nix
> @@ -27,232 +32,227 @@ in {
> [...]
> +              fallthrough in-addr.arpa ip6.arpa
> +            }
> +            prometheus :${toString ports.metrics}
> +            proxy . /etc/resolv.conf
> +            cache 30
> +            loop
> +            reload
> +            loadbalance

I didn't know what exactly that option was saying ;-) After learning what exactly it does I see it has no relation to load balancing across the replicas of the CoreDNS instances.

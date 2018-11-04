From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kubernetes: KubeDNS -> CoreDNS
Date: Sun, 04 Nov 2018 19:04:49 +0000
Message-ID: <49516.rc230600922@nixpkgs.nixlore.dev>
In-Reply-To: <49516.rc230596184@nixpkgs.nixlore.dev>
References: <49516@nixpkgs.nixlore.dev> <49516.rc230596184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49516#discussion_r230600922
X-GitHub-Login: johanot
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

You mean `loadbalance` ? Afaik that's just round-robin DNS? https://github.com/coredns/coredns/tree/master/plugin/loadbalance

.. which.. Is a bit unnecessary in Kubernetes perhaps? Since L4-loadbalancing is implemented through services and L7 can be enabled through ingresses. But.. I guess it can't hurt to enable DNS "loadbalancing", even though I can't think of which queries would return multiple A-records in our cluster. :)

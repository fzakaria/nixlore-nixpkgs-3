From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kubernetes: KubeDNS -> CoreDNS
Date: Thu, 01 Nov 2018 09:48:17 +0000
Message-ID: <49516.rc229987930@nixpkgs.nixlore.dev>
In-Reply-To: <49516.rc229954541@nixpkgs.nixlore.dev>
References: <49516@nixpkgs.nixlore.dev> <49516.rc229954541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49516#discussion_r229987930
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/dns.nix b/nixos/modules/services/cluster/kubernetes/dns.nix
> @@ -27,232 +32,227 @@ in {
> [...]
> -                    httpGet = {
> -                      path = "/metrics";
> -                      port = 10054;
> -                      scheme = "HTTP";
> +                  securityContext = {
> +                    allowPrivilegeEscalation = false;
> +                    capabilities = {
> +                      drop = [ "all" ];

@srhb NET_BIND_SERVICE is used for opening port 53, but I changed the port to 10053. Kube-DNS used 10053 without any issues afaik. Port mapping from 53 -> 10053 is done in the service network layer, and all consumers access the ServiceIP, not the pods directly. I imagine that in some cases or for some CNI's, service layer port mapping might be a problem, for example when tunneling instead of DNAT'ing. But in that case, it would have been a problem for KubeDNS as well and I think we can postpone that discussion for now.

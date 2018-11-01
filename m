From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kubernetes: KubeDNS -> CoreDNS
Date: Thu, 01 Nov 2018 07:02:25 +0000
Message-ID: <49516.rc229954541@nixpkgs.nixlore.dev>
In-Reply-To: <49516.patch.2617b6800d2d@nixpkgs.nixlore.dev>
References: <49516@nixpkgs.nixlore.dev> <49516.patch.2617b6800d2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49516#discussion_r229954541
X-GitHub-Login: srhb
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

Upstream appears to add `NET_BIND_SERVICE`. Do we not care?

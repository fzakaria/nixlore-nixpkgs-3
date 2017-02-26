From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables module: Add new module for nftables firewall settings
Date: Sun, 26 Feb 2017 13:17:42 +0000
Message-ID: <18842.rc103104459@nixpkgs.nixlore.dev>
In-Reply-To: <18842.patch.05ce7f1dec26@nixpkgs.nixlore.dev>
References: <18842@nixpkgs.nixlore.dev> <18842.patch.05ce7f1dec26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18842#discussion_r103104459
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -0,0 +1,173 @@
> [...]
> +            
> +            chain forward {
> +              type filter hook forward priority 0;
> +              reject
> +            }
> +          }
> +          
> +          # Block all IPv6 traffic.

Probably very common at the moment but I really think we shouldn't include this in an example.

> The IAB expects that the IETF will stop requiring IPv4 compatibility in new or extended protocols. Future IETF protocol work will then optimize for and depend on IPv6.

https://www.iab.org/2016/11/07/iab-statement-on-ipv6/

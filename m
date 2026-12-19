From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow multiple ech configurations
Date: Sat, 19 Dec 2026 22:33:55 +0000
Message-ID: <593758.rc4990270369@nixpkgs.nixlore.dev>
In-Reply-To: <593758.patch.0a3fef2d3138@nixpkgs.nixlore.dev>
References: <593758@nixpkgs.nixlore.dev> <593758.patch.0a3fef2d3138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593758#discussion_r4990270369
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219223355.83OLzQClfo1fZBkAe0t0FxEDy7tj5gnvEGV03iOx1ik@z>

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -1561,6 +1589,13 @@ in
>              At least one of services.nginx.resolver.ipv4 and services.nginx.resolver.ipv6 must be true.
>            '';
>          }
> +        {
> +          assertion = !cfg.encryptedClientHello.enable || cfg.encryptedClientHello.configurations != [ ];

This seems a little weird, why an enable option in the first place? Just consider no ECH if the list is empty?

From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/proxychains: init
Date: Thu, 03 Sep 2020 16:25:16 +0000
Message-ID: <86225.rc483105133@nixpkgs.nixlore.dev>
In-Reply-To: <86225@nixpkgs.nixlore.dev>
References: <86225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86225#discussion_r483105133
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/proxychains.nix b/nixos/modules/services/security/proxychains.nix
> @@ -0,0 +1,184 @@
> [...]
> +          let proxyLine = x: "${x.type} ${x.host} ${x.port}";
> +          in ''
> +            [ProxyList]
> +            ${builtins.concatStringsSep "\n" (builtins.map proxyLine xs)}
> +          '';
> +      };
> +
> +      extraConfig = mkOption {

Ideally such an option wouldn't be added unless there's a good reason for it, see also NixOS/rfcs#42

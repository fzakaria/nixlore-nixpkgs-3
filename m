From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keepalived service: init
Date: Sat, 25 Mar 2017 01:18:19 +0000
Message-ID: <22755.rc108024125@nixpkgs.nixlore.dev>
In-Reply-To: <22755.patch.e5809e16802b@nixpkgs.nixlore.dev>
References: <22755@nixpkgs.nixlore.dev> <22755.patch.e5809e16802b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22755#discussion_r108024125
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keepalived/vrrp-options.nix b/nixos/modules/services/networking/keepalived/vrrp-options.nix
> @@ -0,0 +1,141 @@
> [...]
> +        Authentication type:
> +
> +        PASS - Simple password (suggested)
> +        AH - IPSEC (not recommended))
> +      '';
> +    };
> +
> +    authPass = mkOption {

Looks like this ends up in the Store (and so will be world-readable), is that a problem?

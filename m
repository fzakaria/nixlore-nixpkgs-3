From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] keepalived service: init
Date: Sat, 25 Mar 2017 08:46:00 +0000
Message-ID: <22755.rc108031673@nixpkgs.nixlore.dev>
In-Reply-To: <22755.rc108024125@nixpkgs.nixlore.dev>
References: <22755@nixpkgs.nixlore.dev> <22755.rc108024125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22755#discussion_r108031673
X-GitHub-Login: mbrgm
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

I looked this up once more and found that authentication was deprecated in [RFC3768](https://www.ietf.org/rfc/rfc3768.txt) and is only there for backwards compatibility. I'm going to remove the whole authentication section so people don't use a deprecated mechanism.

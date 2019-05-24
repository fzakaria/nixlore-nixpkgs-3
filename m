From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avahi: set service directory and refactor module
Date: Fri, 24 May 2019 14:06:06 +0000
Message-ID: <61945.rc287374777@nixpkgs.nixlore.dev>
In-Reply-To: <61945.rc287350475@nixpkgs.nixlore.dev>
References: <61945@nixpkgs.nixlore.dev> <61945.rc287350475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61945#discussion_r287374777
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -39,215 +37,241 @@ let
> [...]
> -        description= ''
> -          Whether to use POINTTOPOINT interfaces. Might make mDNS unreliable due to usually large
> -          latencies with such links and opens a potential security hole by allowing mDNS access from Internet
> -          connections. Use with care and YMMV!
> -        '';
> -      };
> +    extraServiceFiles = mkOption {
> +      type = types.attrsOf types.str;

I used this prior to now but removed it, because I thought I wouldn't get any advantage from it, because there is no real difference between the types. But having it in the manual sounds like a good reason :+1:

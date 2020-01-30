From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/dnscrypt-proxy2: init
Date: Thu, 30 Jan 2020 14:05:43 +0000
Message-ID: <78543.rc372966389@nixpkgs.nixlore.dev>
In-Reply-To: <78543.patch.92d689d66bf6@nixpkgs.nixlore.dev>
References: <78543@nixpkgs.nixlore.dev> <78543.patch.92d689d66bf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78543#discussion_r372966389
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
> @@ -0,0 +1,80 @@
> [...]
> +            urls = [ "https://download.dnscrypt.info/resolvers-list/v2/public-resolvers.md" ];
> +            cache_file = "public-resolvers.md";
> +            minisign_key = "RWQf6LRCGA9i53mlYecO4IzT51TGPpvWucNSCh1CBM0QTaLn73Y7GFO3";
> +            refresh_delay = 72;
> +          };
> +        }
> +      '';
> +      type = types.attrs;

Hm It's a bit unfortunate that https://github.com/NixOS/nixpkgs/pull/75584 isn't merged yet, because then you could use the json type there, which will allow `mkDefault` and such to work correctly. I'll get to that soon.

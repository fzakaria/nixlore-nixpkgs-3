From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnscrypt-proxy2 service: init
Date: Mon, 20 Jan 2020 21:22:03 +0000
Message-ID: <72815.rc368729855@nixpkgs.nixlore.dev>
In-Reply-To: <72815.patch.a0aadceb7676@nixpkgs.nixlore.dev>
References: <72815@nixpkgs.nixlore.dev> <72815.patch.a0aadceb7676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72815#discussion_r368729855
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
> @@ -0,0 +1,76 @@
> [...]
> +            urls = [ "https://download.dnscrypt.info/resolvers-list/v2/public-resolvers.md" ];
> +            cache_file = "public-resolvers.md";
> +            minisign_key = "RWQf6LRCGA9i53mlYecO4IzT51TGPpvWucNSCh1CBM0QTaLn73Y7GFO3";
> +            refresh_delay = 72;
> +          };
> +        }
> +      '';
> +      type = types.attrs;

Note: Once https://github.com/NixOS/nixpkgs/pull/75584 is merged, the type and generator function from there can be used for this, which will then allow proper merging to happen.

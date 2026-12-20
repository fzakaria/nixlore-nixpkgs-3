From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 3.4.3 -> 4.0.0
Date: Sun, 20 Dec 2026 01:40:08 +0000
Message-ID: <603364.rc4990870604@nixpkgs.nixlore.dev>
In-Reply-To: <603364.patch.f458cf66ab2d@nixpkgs.nixlore.dev>
References: <603364@nixpkgs.nixlore.dev> <603364.patch.f458cf66ab2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603364#discussion_r4990870604
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220014008.1bXBBDTR35QFxLcuwA0NwVrsS4qdGxwtbdHjC3v3GLg@z>

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -197,35 +197,40 @@ in
> [...]
>            };
> -        }
> -      );
> +          server.externalDomain = mkOption {
> +            type = types.str;
> +            default = "";
> +            description = "Domain for publicly shared links, including `http(s)://`.";
> +          };

```suggestion
```
Otherwise that setting cannot be set in the web interface.

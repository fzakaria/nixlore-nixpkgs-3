From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: improve documentation
Date: Wed, 23 Aug 2017 20:00:20 +0000
Message-ID: <28481.rc134855066@nixpkgs.nixlore.dev>
In-Reply-To: <28481.patch.8511a3378b3a@nixpkgs.nixlore.dev>
References: <28481@nixpkgs.nixlore.dev> <28481.patch.8511a3378b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28481#discussion_r134855066
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy.nix b/nixos/modules/services/web-servers/caddy.nix
> @@ -6,90 +6,101 @@ let
> [...]
> -      example = "https://acme-staging.api.letsencrypt.org/directory";
> -      type = types.string;
> -      description = "Certificate authority ACME server. The default (Let's Encrypt production server) should be fine for most people.";
> -    };
> +          root /srv/http
> +          }
> +        '';
> +        type = types.string

A semicolon is missing here. Also, this should rather be `types.lines` so that multiple occurrences of this option will be merged by default.

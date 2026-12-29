From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/h2o: TLS recommendations updates
Date: Tue, 29 Dec 2026 20:22:50 +0000
Message-ID: <598618.rc5090727170@nixpkgs.nixlore.dev>
In-Reply-To: <598618.patch.a1d0f45c90aa@nixpkgs.nixlore.dev>
References: <598618@nixpkgs.nixlore.dev> <598618.patch.a1d0f45c90aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598618#discussion_r5090727170
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229202250.EDJGvPRP8YymBxkZufVghK_XWskmHxzcLZ-hxlCq8cs@z>

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -77,29 +77,20 @@ let
> [...]
> -              pkgs.fetchurl
> -              builtins.readFile
> -              builtins.fromJSON
> -            ];
> +        guidelinesJSON = lib.importJSON (
> +          pkgs.fetchurl {
> +            url = "https://data.tlsref.org/guidelines/${version}.json";
> +            sha256 = "sha256-1ofshHUkrbumHUa+QBgvbK/dctjTcgpTtt+5gqy1wig=";

```suggestion
            hash = "sha256-1ofshHUkrbumHUa+QBgvbK/dctjTcgpTtt+5gqy1wig=";
```

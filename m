From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-sam-cli: 0.16.1 -> 0.19.0
Date: Wed, 07 Aug 2019 14:55:53 +0000
Message-ID: <66125.rc311600570@nixpkgs.nixlore.dev>
In-Reply-To: <66125.patch.2a7a9a395405@nixpkgs.nixlore.dev>
References: <66125@nixpkgs.nixlore.dev> <66125.patch.2a7a9a395405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66125#discussion_r311600570
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
> @@ -13,6 +13,15 @@ let
>          };
>        });
>  
> +      requests = super.requests.overridePythonAttrs (oldAttrs: rec {
> +        version = "2.22.0";

Don't we have this in nixpkgs?
```
 nix eval -f . python3.pkgs.requests.version
"2.22.0"
```

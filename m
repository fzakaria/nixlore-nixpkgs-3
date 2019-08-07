From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-sam-cli: 0.16.1 -> 0.19.0
Date: Wed, 07 Aug 2019 14:56:56 +0000
Message-ID: <66125.rc311601167@nixpkgs.nixlore.dev>
In-Reply-To: <66125.patch.2a7a9a395405@nixpkgs.nixlore.dev>
References: <66125@nixpkgs.nixlore.dev> <66125.patch.2a7a9a395405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66125#discussion_r311601167
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aws-sam-cli/default.nix b/pkgs/development/tools/aws-sam-cli/default.nix
> @@ -13,6 +13,15 @@ let
> [...]
> +        src = oldAttrs.src.override {
> +          inherit version;
> +          sha256 = "1d5ybh11jr5sm7xp6mz8fyc7vrp4syifds91m7sj60xalal0gq0i";
> +        };
> +      });
> +
> +
>        aws-sam-translator = super.aws-sam-translator.overridePythonAttrs (oldAttrs: rec {

This is interesting.

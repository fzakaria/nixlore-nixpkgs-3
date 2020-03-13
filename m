From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Checked maintainers
Date: Fri, 13 Mar 2020 11:41:55 +0000
Message-ID: <82461.rc392178468@nixpkgs.nixlore.dev>
In-Reply-To: <82461.r374235057@nixpkgs.nixlore.dev>
References: <82461@nixpkgs.nixlore.dev> <82461.r374235057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82461#discussion_r392178468
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -93,7 +93,10 @@ rec {
>              res set._definedNames
>          else
>            res;
> -      result = { inherit options config; };
> +      result = {
> +        inherit options;
> +        config = removeAttrs config [ "_module" ];

This is a huge breaking change and I don't understand why you would do this. `_module` is a perfectly valid part of `config` and being able to retrieve it is valuable, particularly when debugging.

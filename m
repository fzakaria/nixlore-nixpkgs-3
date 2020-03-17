From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Minor module improvements
Date: Tue, 17 Mar 2020 18:16:22 +0000
Message-ID: <82751.rc393878798@nixpkgs.nixlore.dev>
In-Reply-To: <82751.rc393368685@nixpkgs.nixlore.dev>
References: <82751@nixpkgs.nixlore.dev> <82751.rc393368685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82751#discussion_r393878798
X-GitHub-Login: infinisil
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

This wouldn't be directly accessable for NixOS, since `nixos/lib/eval-config.nix` and `nixos/default.nix` don't expose that attribute. I'm not opposed to this change here though.

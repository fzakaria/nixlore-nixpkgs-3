From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Thu, 05 Sep 2019 22:16:53 +0000
Message-ID: <66274.rc321506583@nixpkgs.nixlore.dev>
In-Reply-To: <66274.patch.240649a5100f@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.patch.240649a5100f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r321506583
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -180,15 +171,67 @@ let
> [...]
> +                 _secret = "/path/to/secret";
> +               };
> +             };
> +           }
> +         ];
> +       } "_secret" -> { ".example[1].relevant.secret" = "/path/to/secret"; }
> +  */
> +  recursiveGetAttrWithJqPrefix = item: attr:

I think these two functions, plus the pattern to insert secrets are much more useful for nixos secret management in general, to be hidden in the gitlab module only. Thanks a lot for writing it :heart:

Could this be moved to `nixos/lib/utils.nix`, with maybe a line of docs in `nixos/doc`? I think other services can make use of that, too…

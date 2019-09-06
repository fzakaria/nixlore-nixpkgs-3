From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Fri, 06 Sep 2019 15:32:19 +0000
Message-ID: <66274.rc321791289@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc321506583@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc321506583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r321791289
X-GitHub-Login: talyz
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

@flokli I simplified the usage a bit, so that the pattern of using the functions together and outputting the JSON to a file for input is no longer necessary. Does it look okay?

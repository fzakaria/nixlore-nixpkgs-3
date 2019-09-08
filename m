From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Sun, 08 Sep 2019 10:52:51 +0000
Message-ID: <66274.rc322003037@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc321506583@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc321506583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r322003037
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

No worries. :) Okay, great! Yeah, I think it should be in the docs, but I couldn't find a good spot. Maybe there should be a `Utility Functions` subsection to the `Functions reference` in the nixpkgs manual?

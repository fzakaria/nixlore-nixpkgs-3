From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gitlab: Add support for secure secrets and more
Date: Sat, 07 Sep 2019 19:52:13 +0000
Message-ID: <66274.rc321981455@nixpkgs.nixlore.dev>
In-Reply-To: <66274.rc321506583@nixpkgs.nixlore.dev>
References: <66274@nixpkgs.nixlore.dev> <66274.rc321506583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66274#discussion_r321981455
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

Sorry, somehow I missed the notification. I guess it's fine for now to have it as multi-line comments. Thanks!

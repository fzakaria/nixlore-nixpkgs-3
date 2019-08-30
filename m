From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS module for GNU Mailman Core
Date: Fri, 30 Aug 2019 13:24:10 +0000
Message-ID: <67708.rc319510188@nixpkgs.nixlore.dev>
In-Reply-To: <67708.patch.c1c1ce72213d@nixpkgs.nixlore.dev>
References: <67708@nixpkgs.nixlore.dev> <67708.patch.c1c1ce72213d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67708#discussion_r319510188
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -0,0 +1,120 @@
> [...]
> +        message = "Mailman requires Postfix";
> +      }
> +      { assertion = config.services.postfix.recipientDelimiter == "+";
> +        message = "Postfix's recipientDelimiter must be set to '+'.";
> +      }
> +    ];
> +
> +    users.users = singleton {

With the future deprecation of `loaOf` (see https://github.com/NixOS/nixpkgs/pull/63103), users and groups shouldn't be set with `singleton` anymore. `users.users.mailman = { group = ...; uid = ...; }` works.

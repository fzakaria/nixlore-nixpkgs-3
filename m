From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS module for GNU Mailman Core
Date: Fri, 30 Aug 2019 15:49:44 +0000
Message-ID: <67708.rc319573378@nixpkgs.nixlore.dev>
In-Reply-To: <67708.rc319515192@nixpkgs.nixlore.dev>
References: <67708@nixpkgs.nixlore.dev> <67708.rc319515192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67708#discussion_r319573378
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -0,0 +1,120 @@
> [...]
> +        message = "Postfix's recipientDelimiter must be set to '+'.";
> +      }
> +    ];
> +
> +    users.users = singleton {
> +      name = "mailman";
> +      group = "mailman";
> +      uid = config.ids.uids.mailman;

You've both been long-time contributors with a good feel for the landscape of the NixOS ecosystem, and you both do a lot of really good work. I know not everybody has decided to move to using PRs but for what it is worth I think overall the community has been moving to a mentality that directly pushing patches should ultimately be deprecated.

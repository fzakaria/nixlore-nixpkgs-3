From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS module for GNU Mailman Core
Date: Fri, 30 Aug 2019 16:00:24 +0000
Message-ID: <67708.rc319577609@nixpkgs.nixlore.dev>
In-Reply-To: <67708.rc319510188@nixpkgs.nixlore.dev>
References: <67708@nixpkgs.nixlore.dev> <67708.rc319510188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67708#discussion_r319577609
X-GitHub-Login: peti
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

6b87772ca4a0b7d8448365b4f1c1a08a904fb3e8

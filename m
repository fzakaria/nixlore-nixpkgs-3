From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postfix: add whitespace support for submission parameters
Date: Mon, 21 Dec 2026 22:19:19 +0000
Message-ID: <605285.rc5008756326@nixpkgs.nixlore.dev>
In-Reply-To: <605285.patch.333b6504859f@nixpkgs.nixlore.dev>
References: <605285@nixpkgs.nixlore.dev> <605285.patch.333b6504859f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605285#discussion_r5008756326
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221221919.67ux0K2XrwRX6ut5rEhfxitHH0KBidaBzNiMQ-euMdo@z>

> diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
> @@ -209,6 +209,31 @@ let
> [...]
> +              "\n"
> +              "\r"
> +            ]
> +          then
> +            "{ ${opt} = ${val} }"
> +          else
> +            "${opt}=${val}"
> +        )

Why not

```suggestion
          # Use long form parameter syntax to protect whitespaces in parameter values
          # per https://www.postfix.org/master.5.html
          "{ ${opt} = ${val} }"
```
?
I don't think we need to be so concerned about readability.

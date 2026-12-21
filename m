From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postfix: add whitespace support for submission parameters
Date: Mon, 21 Dec 2026 23:04:02 +0000
Message-ID: <605285.rc5009193218@nixpkgs.nixlore.dev>
In-Reply-To: <605285.rc5008756326@nixpkgs.nixlore.dev>
References: <605285@nixpkgs.nixlore.dev> <605285.rc5008756326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605285#discussion_r5009193218
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221230402.mIMYIeDBomTQM1fJv_cJyseGJeXLX1agBt7aAnigkqc@z>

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

I prefer keeping the module simple instead.

From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 21:26:36 +0000
Message-ID: <553364.rc4591814883@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580311773@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580311773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4591814883
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116212636.seEIcXb2oqtSxStLoBD6rQeMfd58pLyewU0bVgXb9qw@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,459 @@ rec {
> [...]
> +                ]
> +                ++ optional (doc.description == null) "description"
> +              )
> +              // tRes.schema
> +              // optionalAttrs (opt ? default && isJsonValue opt.default) { default = opt.default; }
> +              // optionalAttrs (doc ? default) { defaultText = doc.default; }
> +              // {
> +                nixType = doc.type;

yes i included that before your review, i'm guessing you started the review before the push :)

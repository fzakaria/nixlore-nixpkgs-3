From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add FIPS feature for 3.x openssl
Date: Fri, 09 Oct 2026 07:57:31 +0000
Message-ID: <571493.rc4227940400@nixpkgs.nixlore.dev>
In-Reply-To: <571493.patch.a61bd99885ed@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev> <571493.patch.a61bd99885ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493#discussion_r4227940400
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261009075731.ZL8meLd19fsBn2WlE61A69yqFjCpl8NAXBZiZWNeLYY@z>

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -339,22 +382,19 @@ let
> [...]
> +                lib.generators.toINI { } {
> +                  "${provider.name}_sect" = {
> +                    activate = 1;
> +                  };
> +                }
> +              }' >> $etc/etc/ssl/openssl.cnf
> +            ''}
> +          '') providers

Is this hunk only formatting changes?

If so, please split it into a separate commit.

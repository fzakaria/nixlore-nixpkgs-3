From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: update documentation
Date: Fri, 01 May 2020 19:52:52 +0000
Message-ID: <86347.rc418709342@nixpkgs.nixlore.dev>
In-Reply-To: <86347.rc418697616@nixpkgs.nixlore.dev>
References: <86347@nixpkgs.nixlore.dev> <86347.rc418697616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86347#discussion_r418709342
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -87,13 +87,13 @@ let
> [...]
>              "mydomain.org" = null;
>            }
>          '';
>          description = ''
> -          A list of extra domain names, which are included in the one certificate to be issued, with their
> -          own server roots if needed.
> +          A list of extra domain names, which are included in the one certificate to be issued.
> +          Setting a distinct server root is deprecated and not functional in 20.03+

Also, maybe it's also time to remove the acme root from this example: https://github.com/NixOS/nixpkgs/blob/c9f6e5f161f64701bce0527c80628eb637eae0ac/nixos/modules/security/acme.nix#L253

From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: update documentation
Date: Fri, 01 May 2020 22:45:01 +0000
Message-ID: <86347.rc418768167@nixpkgs.nixlore.dev>
In-Reply-To: <86347.rc418697616@nixpkgs.nixlore.dev>
References: <86347@nixpkgs.nixlore.dev> <86347.rc418697616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86347#discussion_r418768167
X-GitHub-Login: m1cr0man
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

So I actually tried doing that back when I did the DNS-01 update, but I couldn't figure out how to add a deprecation warning to a submodule (which is what the certs are). When I rewrite the whole module I'm actually going to add a warning and a rewrite rule to change them to a list.

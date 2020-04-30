From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: update documentation
Date: Thu, 30 Apr 2020 09:44:48 +0000
Message-ID: <86347.rc417887468@nixpkgs.nixlore.dev>
In-Reply-To: <86347.patch.037ef70d5cba@nixpkgs.nixlore.dev>
References: <86347@nixpkgs.nixlore.dev> <86347.patch.037ef70d5cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86347#discussion_r417887468
X-GitHub-Login: flokli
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

```suggestion
          Support for configuring distinct challenge webroots has been dropped.
          Challenges are saved from the same folder.
```

I had to think two times here what "server root" means.

This was a way to provide an alternative webroot to serve challenges for that specific domain.

Am I right to assume lego doesn't support that anymore, and we put all challenges into the same folder (and nginx for example defaults the per-vhost `acmeRoot` option to the same locaiton).

We should also add this to the 20.03 release notes.

From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: update documentation
Date: Fri, 01 May 2020 19:23:38 +0000
Message-ID: <86347.rc418697616@nixpkgs.nixlore.dev>
In-Reply-To: <86347.patch.037ef70d5cba@nixpkgs.nixlore.dev>
References: <86347@nixpkgs.nixlore.dev> <86347.patch.037ef70d5cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86347#discussion_r418697616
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

This might be off-topic for this PR, but on top of this message, could we generate a eval-time warning using the assertion module https://github.com/NixOS/nixpkgs/blob/b67bc34d4e3de1e89b8bb7cd6e375ba44f1ae8ca/nixos/modules/misc/assertions.nix#L21 if `acmeRoot!=null` here?

Do we plan to backport this commit to 19.09? If not, I think this is safe to assume this option is deprecated and not functional, hence dropping the `in 20.03+` part of this message.

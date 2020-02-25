From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: disable virtual test with networkd
Date: Tue, 25 Feb 2020 11:40:15 +0000
Message-ID: <81013.rc383826760@nixpkgs.nixlore.dev>
In-Reply-To: <81013.rc383815018@nixpkgs.nixlore.dev>
References: <81013@nixpkgs.nixlore.dev> <81013.rc383815018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81013#discussion_r383826760
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -463,7 +463,9 @@ let
>          };
>        };
>  
> -      testScript = ''
> +      # The test is disabled for systemd-networkd.
> +      # See the commit message of a3a441c.
> +      testScript = optionalString (!networkd) ''

I tried setting the attrset to `null` or `{ }` but it doesn't work.

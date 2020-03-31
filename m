From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: disable virtual test with networkd
Date: Tue, 31 Mar 2020 08:51:56 +0000
Message-ID: <81013.rc400746665@nixpkgs.nixlore.dev>
In-Reply-To: <81013.rc383815018@nixpkgs.nixlore.dev>
References: <81013@nixpkgs.nixlore.dev> <81013.rc383815018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81013#discussion_r400746665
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

ping. I'd like to fix this before the final release of 20.03

From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Updated fix for Perl programs on Darwin
Date: Sun, 18 Aug 2019 21:14:18 +0000
Message-ID: <66446.rc315002621@nixpkgs.nixlore.dev>
In-Reply-To: <66446.patch.8036b0f01515@nixpkgs.nixlore.dev>
References: <66446@nixpkgs.nixlore.dev> <66446.patch.8036b0f01515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66446#discussion_r315002621
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -18961,12 +18974,16 @@ let
>        sha256 = "15xyrwv08fw8jmpydwzks26ipxnzliwddgyjcfqiaj0p7lwlhmx1";
>      };
>  
> +    buildInputs = stdenv.lib.optionals stdenv.isDarwin [ gnused shortenPerlShebang ];

Fixed.

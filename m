From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ham: init at (unstable-)2019-01-22
Date: Sun, 13 Jan 2019 06:33:27 +0000
Message-ID: <53817.rc247335608@nixpkgs.nixlore.dev>
In-Reply-To: <53817.patch.8d53c3474363@nixpkgs.nixlore.dev>
References: <53817@nixpkgs.nixlore.dev> <53817.patch.8d53c3474363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53817#discussion_r247335608
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -6731,6 +6758,48 @@ let
>      };
>    };
>  
> +  ham = buildPerlPackage rec {
> +    date = "20180212";
> +    rev = "9c5a38941d541516c7c9617de5c8b59db5bc1717";
> +    name = "ham-${date}." + (stdenv.lib.substring 0 8 "${rev}");

Nixpkgs likes to format `version` when it's a commit from a repo as `YYYY-MM-DD` being the timestamp of the commit.
Also add `unstable` to the name.

> https://nixos.org/nixpkgs/manual/#sec-package-naming

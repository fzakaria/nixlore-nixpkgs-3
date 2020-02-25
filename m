From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.MozillaCA: replace outdated cacert.pem with pkgs.cacert
Date: Tue, 25 Feb 2020 18:54:05 +0000
Message-ID: <80991.rc384058685@nixpkgs.nixlore.dev>
In-Reply-To: <80991.patch.243b4cd69ed1@nixpkgs.nixlore.dev>
References: <80991@nixpkgs.nixlore.dev> <80991.patch.243b4cd69ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80991#discussion_r384058685
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -13120,6 +13120,13 @@ let
>        url = mirror://cpan/authors/id/A/AB/ABH/Mozilla-CA-20180117.tar.gz;
>        sha256 = "f2cc9fbe119f756313f321e0d9f1fac0859f8f154ac9d75b1a264c1afdf4e406";
>      };
> +
> +    buildInputs = [ pkgs.cacert ];

This line should be unnecessary.

From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.MozillaCA: replace outdated cacert.pem with pkgs.cacert
Date: Tue, 25 Feb 2020 19:05:27 +0000
Message-ID: <80991.rc384064980@nixpkgs.nixlore.dev>
In-Reply-To: <80991.patch.243b4cd69ed1@nixpkgs.nixlore.dev>
References: <80991@nixpkgs.nixlore.dev> <80991.patch.243b4cd69ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80991#discussion_r384064980
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -13120,6 +13120,16 @@ let
> [...]
> +    buildInputs = [ pkgs.cacert ];
> +
> +    postPatch = ''
> +      rm lib/Mozilla/CA/cacert.pem
> +      rmdir lib/Mozilla/CA
> +      substituteInPlace lib/Mozilla/CA.pm \
> +        --replace 'return $file;' 'return "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";';
> +    '';

Sorry, turned into a hard link.

Fixed.

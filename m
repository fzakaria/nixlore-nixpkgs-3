From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.MozillaCA: replace outdated cacert.pem with pkgs.cacert
Date: Tue, 25 Feb 2020 18:53:36 +0000
Message-ID: <80991.rc384058453@nixpkgs.nixlore.dev>
In-Reply-To: <80991.patch.243b4cd69ed1@nixpkgs.nixlore.dev>
References: <80991@nixpkgs.nixlore.dev> <80991.patch.243b4cd69ed1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80991#discussion_r384058453
X-GitHub-Login: Mic92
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

I am not sure what you are mean by `canonicalized`. @conferno solution looks ok to me.

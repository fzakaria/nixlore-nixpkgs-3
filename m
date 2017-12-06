From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mydumper: init at 0.9.3
Date: Wed, 06 Dec 2017 15:40:36 +0000
Message-ID: <32385.rc155272281@nixpkgs.nixlore.dev>
In-Reply-To: <32385.patch.3025eb446bcf@nixpkgs.nixlore.dev>
References: <32385@nixpkgs.nixlore.dev> <32385.patch.3025eb446bcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32385#discussion_r155272281
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/mydumper/default.nix b/pkgs/tools/backup/mydumper/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo   = "mydumper";
> +    rev    = "eef4d8291803e9ba57b4e58458cec3f4f7f0b203";
> +    sha256 = "139v6707sxyslg7n1fii8b1ybdq50hbqhc8zf6p1cr3h2hhl6ns9";
> +  };
> +
> +  buildInputs = [ cmake glib mariadb.client.dev libressl pcre pkgconfig zlib ];
> +
> +  meta = with stdenv.lib; {

Are you willing to maintain this package?
If so please add yourself as a maintainer in https://github.com/NixOS/nixpkgs/blob/master/lib/maintainers.nix

Personally I'm very reluctant to merge new packages without a maintainer.

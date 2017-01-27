From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx-config-formatter: Init at 2016-06-16
Date: Fri, 27 Jan 2017 00:16:09 +0000
Message-ID: <22179.rc98122552@nixpkgs.nixlore.dev>
In-Reply-To: <22179.rc98061032@nixpkgs.nixlore.dev>
References: <22179@nixpkgs.nixlore.dev> <22179.rc98061032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22179#discussion_r98122552
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4697,6 +4697,25 @@ in {
> [...]
> +    installPhase = ''
> +mkdir -p $out/bin
> +cat <<EOF > $out/bin/nginxfmt
> +#!${stdenv.shell}
> +${pkgs.python3}/bin/python $src/nginxfmt.py "\$@"
> +EOF
> +chmod a+x $out/bin/nginxfmt
> +'';

If the source derivation only has one file then it's not really a problem to depend on it.

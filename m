From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx-config-formatter: Init at 2016-06-16
Date: Fri, 27 Jan 2017 14:34:55 +0000
Message-ID: <22179.rc98212947@nixpkgs.nixlore.dev>
In-Reply-To: <22179.rc98061032@nixpkgs.nixlore.dev>
References: <22179@nixpkgs.nixlore.dev> <22179.rc98061032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22179#discussion_r98212947
X-GitHub-Login: Baughn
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

makeWrapper doesn't seem to let me specify a custom interpreter.

But that's fine. Specifying python3 in buildInputs makes the shebang patching work.

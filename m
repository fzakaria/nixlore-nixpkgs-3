From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i2pd: 2.15.0 -> 2.17.0
Date: Sat, 20 Jan 2018 00:09:37 +0000
Message-ID: <34063.rc162761797@nixpkgs.nixlore.dev>
In-Reply-To: <34063.rc162747040@nixpkgs.nixlore.dev>
References: <34063@nixpkgs.nixlore.dev> <34063.rc162747040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34063#discussion_r162761797
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/i2pd/default.nix b/pkgs/tools/networking/i2pd/default.nix
> @@ -1,19 +1,19 @@
> [...]
>      repo = pname;
>      rev = version;
> -    sha256 = "02nyk76q2ag0495ph62i0jij27nxpy6qvryjp25wah8f69k7bgfs";
> +    sha256 = "1yl5h7mls50vkg7x5510mljmgsm02arqhcanwkrqw4ilwvcp1mgz";
>    };
>  
> -  buildInputs = [ boost zlib openssl ];
> +  buildInputs = [ boost165 zlib openssl ];

This is mostly useful for tracking which derivations depend on older versions (that will be deleted in the future once no package depends on them) and trying to switch them to newer versions of their dependencies en masse. This does not quite apply to python (python3 can be seen as less an upgrade and more a different thing, like qt4 and qt5, gtk2 and gtk3, gnupg1 and gnupg, grub and grub2), so IMHO both approaches are fine, and AFAIK referring to python3 in Python 3 derivations is more prevalent.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscan2pdf: init at 2.3.0
Date: Tue, 22 Jan 2019 02:42:59 +0000
Message-ID: <54434.rc249625994@nixpkgs.nixlore.dev>
In-Reply-To: <54434.patch.b73c41647043@nixpkgs.nixlore.dev>
References: <54434@nixpkgs.nixlore.dev> <54434.patch.b73c41647043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54434#discussion_r249625994
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -6302,6 +6327,20 @@ let
> [...]
> +  GlibObjectIntrospection = buildPerlPackage rec {
> +    name = "Glib-Object-Introspection-0.046";
> +    src = fetchurl {
> +      url = "mirror://cpan/authors/id/X/XA/XAOC/${name}.tar.gz";
> +      sha256 = "1d3gl943p27gd42kxc1i9sp5z55gpgcslz1jvx7cxd6mflhdlck6";
> +    };
> +    buildInputs = [ Glib ExtUtilsDepends ExtUtilsPkgConfig ];
> +    propagatedBuildInputs = [ pkgs.gnome3.gobject-introspection ];

```suggestion
    propagatedBuildInputs = [ pkgs.gobject-introspection ];
```

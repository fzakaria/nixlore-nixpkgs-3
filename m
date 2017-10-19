From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [NixOS-17.09] Fix graphite crash by upgrading from 0.9.15 -> 1.0.2
Date: Thu, 19 Oct 2017 12:31:13 +0000
Message-ID: <30277.rc145684555@nixpkgs.nixlore.dev>
In-Reply-To: <30277.rc145393088@nixpkgs.nixlore.dev>
References: <30277@nixpkgs.nixlore.dev> <30277.rc145393088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30277#discussion_r145684555
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8304,14 +8304,14 @@ in {
> [...]
>  
>      src = pkgs.fetchurl {
>        url = "mirror://pypi/d/django-tagging/${name}.tar.gz";
> -      sha256 = "03zlbq13rydfh28wh0jk3x3cjk9x6jjmqnx1i3ngjmfwbxf8x6j1";
> +      sha256 = "0617azpmp6jpg3d88v2ir97qrc9aqcs2s9gyvv9bgf2cp55khxhs";
>      };
> -    propagatedBuildInputs = with self; [ django ];
> +    propagatedBuildInputs = with self; [ django_1_8 ];

What if I then do `python.withPackages(ps: with ps; [ graphite_web django_tagging ])`. Then I'll get two versions of `django_tagging` in a closure. We can't have that!

The only solution to picking the correct versions is overriding the package set, e.g. `python.override { packageOverrides = super: self: { }; }`

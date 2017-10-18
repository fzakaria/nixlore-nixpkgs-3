From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [NixOS-17.09] Fix graphite crash by upgrading from 0.9.15 -> 1.0.2
Date: Wed, 18 Oct 2017 12:05:35 +0000
Message-ID: <30277.rc145393088@nixpkgs.nixlore.dev>
In-Reply-To: <30277.patch.8f4497c97928@nixpkgs.nixlore.dev>
References: <30277@nixpkgs.nixlore.dev> <30277.patch.8f4497c97928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30277#discussion_r145393088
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

@basvandijk this is incorrect; we don't depend on specific versions. Instead, when you need this package with this version of Django the package set needs to be overridden. Can you open a PR with a fix?

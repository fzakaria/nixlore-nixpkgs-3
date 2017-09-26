From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] oslo-config: fix build
Date: Tue, 26 Sep 2017 16:40:34 +0000
Message-ID: <29602.rc141113508@nixpkgs.nixlore.dev>
In-Reply-To: <29602.patch.1b628fb02322@nixpkgs.nixlore.dev>
References: <29602@nixpkgs.nixlore.dev> <29602.patch.1b628fb02322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29602#discussion_r141113508
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7333,6 +7350,9 @@ in {
>        webtest
>        zope_component
>        zope_interface
> +      plaster
> +      plaster-pastedeploy
> +      hupper

why are these added to `buildInputs`? Seems to be needed at runtime (install_requires).

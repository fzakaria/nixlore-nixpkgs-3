From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldgallery: init at 2.0
Date: Fri, 25 Sep 2020 15:50:42 +0000
Message-ID: <86599.rc495078987@nixpkgs.nixlore.dev>
In-Reply-To: <86599.rc418974092@nixpkgs.nixlore.dev>
References: <86599@nixpkgs.nixlore.dev> <86599.rc418974092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86599#discussion_r495078987
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
> @@ -7,6 +7,8 @@
>  # files.
>  self: super: {
>  
> +  ldgallery-compiler = self.callPackage ../../tools/graphics/ldgallery/compiler { };
> +

It turns out that the "compiler" part of ldgallery is not really usable without the "viewer" part which requires NodeJS to build.
Both versions also need to be kept in sync for the package to work.
This prevents ldgallery-compiler from being publishable to Hackage alone.

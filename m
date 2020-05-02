From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldgallery: init at 2.0
Date: Sat, 02 May 2020 15:50:01 +0000
Message-ID: <86599.rc418974092@nixpkgs.nixlore.dev>
In-Reply-To: <86599.patch.0f005c213275@nixpkgs.nixlore.dev>
References: <86599@nixpkgs.nixlore.dev> <86599.patch.0f005c213275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86599#discussion_r418974092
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

The program is a command line tool and not a library, so I'm not sure whether it belongs to Hackage, or even to this listing. Is it sensible to put it in "non-hackage-packages"?

From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldgallery: init at 2.0
Date: Tue, 05 May 2020 00:52:57 +0000
Message-ID: <86599.rc419811030@nixpkgs.nixlore.dev>
In-Reply-To: <86599.rc418974092@nixpkgs.nixlore.dev>
References: <86599@nixpkgs.nixlore.dev> <86599.rc418974092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86599#discussion_r419811030
X-GitHub-Login: cdepillabout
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

It is easiest for us if it is on Hackage.

It if was on Hackage, then you wouldn't need the `pkgs/tools/graphics/ldgallery/compiler/default.nix`, since the Haskell automation in nixpkgs would keep it up to date automatically.

Hackage provides hosting for quite a few command line tools that don't provide a library.

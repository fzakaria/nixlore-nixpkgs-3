From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: enable working, fix fixable, disable broken tests
Date: Wed, 08 Aug 2018 18:01:09 +0000
Message-ID: <44739.rc208679028@nixpkgs.nixlore.dev>
In-Reply-To: <44739.patch.4ccb65f3c015@nixpkgs.nixlore.dev>
References: <44739@nixpkgs.nixlore.dev> <44739.patch.4ccb65f3c015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44739#discussion_r208679028
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
> @@ -31,6 +31,8 @@ stdenv.mkDerivation rec {
>  
>    configureFlags = optional stdenv.isDarwin "--without-x";
>  
> +  doCheck = false; # fails 1 out of 12 tests with "Fontconfig error: Cannot load default config file"

I wonder if `makeFontsConf` would help with this… (still a mergeable improvement as-is, of course)

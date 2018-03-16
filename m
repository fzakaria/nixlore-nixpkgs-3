From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Fri, 16 Mar 2018 23:33:52 +0000
Message-ID: <37196.rc175236510@nixpkgs.nixlore.dev>
In-Reply-To: <37196.patch.af86bf34ff2d@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev> <37196.patch.af86bf34ff2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#discussion_r175236510
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidjson/default.nix b/pkgs/development/libraries/rapidjson/default.nix
> @@ -13,14 +13,16 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ pkgconfig cmake ];
>  
> -  # detected by gcc7
> -  NIX_CFLAGS_COMPILE = [ "-Wno-error=implicit-fallthrough" ];
> +  preConfigure = ''
> +    substituteInPlace CMakeLists.txt --replace "-Werror" ""

Can you add a comment why we need to disable errors completely?

From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivan: 054 -> 055
Date: Fri, 21 Dec 2018 20:24:19 +0000
Message-ID: <52642.rc243684321@nixpkgs.nixlore.dev>
In-Reply-To: <52642.patch.2b0699b2c4a6@nixpkgs.nixlore.dev>
References: <52642@nixpkgs.nixlore.dev> <52642.patch.2b0699b2c4a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52642#discussion_r243684321
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ivan/default.nix b/pkgs/games/ivan/default.nix
> @@ -18,11 +18,8 @@ stdenv.mkDerivation rec {
>  
>    hardeningDisable = ["all"];
>  
> -  # To store bone and high score files in ~/.ivan of the current user
> -  patches = [./new.patch];
> -
>    # Enable wizard mode
> -  cmakeFlags = ["-DCMAKE_CXX_FLAGS=-DWIZARD" "-DFORCE_HOME_AS_STATE_DIR=ON"];

This is off by default https://github.com/Attnam/ivan/blob/master/CMakeLists.txt#L16

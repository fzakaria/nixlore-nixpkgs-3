From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3: Add C++ compiler support for distutils (on non gcc systems)
Date: Sat, 29 Jul 2017 09:52:27 +0000
Message-ID: <27649.rc130217655@nixpkgs.nixlore.dev>
In-Reply-To: <27649.rc129625409@nixpkgs.nixlore.dev>
References: <27649@nixpkgs.nixlore.dev> <27649.rc129625409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27649#discussion_r130217655
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/3.6/default.nix b/pkgs/development/interpreters/python/cpython/3.6/default.nix
> @@ -64,6 +64,14 @@ in stdenv.mkDerivation {
>      substituteInPlace configure --replace '-Wl,-stack_size,1000000' ' '
>    '';
>  
> +  patches = optionals (!(stdenv.cc.isGNU or false)) [

@LnL7 has a valid point but I would prefer to keep the Python interpreter as vanilla as possible and therefore only apply patch when really necessary.

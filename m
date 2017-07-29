From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3: Add C++ compiler support for distutils (on non gcc systems)
Date: Sat, 29 Jul 2017 15:34:54 +0000
Message-ID: <27649.rc130222865@nixpkgs.nixlore.dev>
In-Reply-To: <27649.rc129625409@nixpkgs.nixlore.dev>
References: <27649@nixpkgs.nixlore.dev> <27649.rc129625409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27649#discussion_r130222865
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/3.6/default.nix b/pkgs/development/interpreters/python/cpython/3.6/default.nix
> @@ -64,6 +64,14 @@ in stdenv.mkDerivation {
>      substituteInPlace configure --replace '-Wl,-stack_size,1000000' ' '
>    '';
>  
> +  patches = optionals (!(stdenv.cc.isGNU or false)) [

I generally prefer to minimize amount of "branchy" logic between platforms, if we can pull it off. I'd make this unconditional, adding a comment saying what we say here, i.e., that gcc is okay with it and clang isn't, and we're doing this so we don't bake in assumptions about weird behavior in specific compilers.

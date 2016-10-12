From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Darwin stdenv to work on Sierra
Date: Wed, 12 Oct 2016 18:09:13 +0000
Message-ID: <19470.rc83064883@nixpkgs.nixlore.dev>
In-Reply-To: <19470.patch.d8a0307a5d36@nixpkgs.nixlore.dev>
References: <19470@nixpkgs.nixlore.dev> <19470.patch.d8a0307a5d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19470#discussion_r83064883
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/3.7/llvm.nix b/pkgs/development/compilers/llvm/3.7/llvm.nix
> @@ -35,6 +35,18 @@ in stdenv.mkDerivation rec {
> [...]
> +  # paths. This mostly exists because sandbox builds don't work very well on Darwin
> +  # and sometimes you get weird behavior if CMake finds go in your system path.
> +  # This would be far prettier if there were a CMake option to just disable bindings
> +  # but from what I can tell, there isn't such a thing. The file in question only
> +  # contains `if(WIN32)` conditions to check whether to disable bindings, so making
> +  # those always succeed has the net effect of disabling all bindings.
> +  prePatch = ''
> +    substituteInPlace cmake/config-ix.cmake --replace "if(WIN32)" "if(1)"

This is pretty hacky. Should someone try to get an llvm option to do this?

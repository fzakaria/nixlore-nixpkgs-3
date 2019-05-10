From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scopes: init
Date: Fri, 10 May 2019 19:44:27 +0000
Message-ID: <61209.rc283019610@nixpkgs.nixlore.dev>
In-Reply-To: <61209.patch.4c01df68b630@nixpkgs.nixlore.dev>
References: <61209@nixpkgs.nixlore.dev> <61209.patch.4c01df68b630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61209#discussion_r283019610
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scopes/default.nix b/pkgs/development/compilers/scopes/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    repo = "scopes";
> +    rev = "3c5fd78";
> +    sha256 = "1im9lm0j4j4d797mwn97zfsfh91rls1arw52filzdi3wlq4zgxfi";
> +  };
> +  nativeBuildInputs = [ genie spirv-tools spirv-cross ];
> +  buildInputs = [ llvm clang-unwrapped ];
> +  postPatch = ''
> +    substituteInPlace genie.lua \

Patching like this will prove to be problematic as if any of the substitutions fail it's going to be very silent about it.

Using a patch with `substituteAll` where you can put environment variables in the patch to replace them with nix store paths would be much better.

See https://github.com/NixOS/nixpkgs/blob/9e6740c7ad610abba13a40f02d5eac93874b8bc8/pkgs/development/libraries/flatpak/default.nix#L19 for example. Note that the variables must be valid in bash.

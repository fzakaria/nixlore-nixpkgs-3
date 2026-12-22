From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.{bintools{,-unwrapped,NoLibc},tblgen}: Fix metadata
Date: Tue, 22 Dec 2026 00:23:43 +0000
Message-ID: <605112.rc5009872625@nixpkgs.nixlore.dev>
In-Reply-To: <605112.rc5005540480@nixpkgs.nixlore.dev>
References: <605112@nixpkgs.nixlore.dev> <605112.rc5005540480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605112#discussion_r5009872625
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222002343.GBC_HAQxoSTkyxrWRcdkUcXazdXwgLEhPV8dL5BdT_Q@z>

> diff --git a/pkgs/development/compilers/llvm/common/tblgen.nix b/pkgs/development/compilers/llvm/common/tblgen.nix
> @@ -123,6 +123,8 @@ let
>        mkdir -p $out/bin
>        cp "''${targets[@]/#/bin/}" $out/bin
>      '';
> +
> +    meta = llvm_meta;

Done. I made a description by mixing a bit of the docs, but I'm not sure if that's a good idea. (I also added it in a `Co-Authored-By` trailer, since it wrote most of the PR at this point.)

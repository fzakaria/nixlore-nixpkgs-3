From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: update bootstrap 8.6.3 -> 8.6.5, add aarch64 support
Date: Sat, 21 Mar 2020 08:54:29 +0000
Message-ID: <83048.rc395975239@nixpkgs.nixlore.dev>
In-Reply-To: <83048.patch.731b879a6d15@nixpkgs.nixlore.dev>
References: <83048@nixpkgs.nixlore.dev> <83048.patch.731b879a6d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83048#discussion_r395975239
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.6.5-binary.nix b/pkgs/development/compilers/ghc/8.6.5-binary.nix
> @@ -24,27 +25,33 @@ let
> [...]
> -      sha256 = "1hbzk57v45176kxcx848p5jn5p1xbp2129ramkbzsk6plyhnkl3r";
> +      sha256 = "0s9188vhhgf23q3rjarwhbr524z6h2qga5xaaa2pma03sfqvvhfz";
>      };
>    }.${stdenv.hostPlatform.system}
>      or (throw "cannot bootstrap GHC on this platform"));
>  
>    nativeBuildInputs = [ perl ];
> +  propagatedBuildInputs = lib.optional stdenv.isAarch64 [ llvm ];

I think the big question from https://github.com/NixOS/nixpkgs/pull/80355#pullrequestreview-364288760 is, "Why is this needed?"

It seems strange that aarch64 would need this, but nothing else would.  Additionally, why is this not needed for the non-bootstrap GHCs?

I don't really have any knowledge of how GHC is built, or how aarch64 works, but this just _seems_ like the wrong solution.

If this is actually needed, then ideally there would be a comment on this line explaining it (and possibly linking to upstream GHC documentation justifying it).

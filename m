From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc912: fix cross build picking up target libffi
Date: Sat, 26 Dec 2026 21:46:48 +0000
Message-ID: <607766.rc5062960847@nixpkgs.nixlore.dev>
In-Reply-To: <607766.rc5062928052@nixpkgs.nixlore.dev>
References: <607766@nixpkgs.nixlore.dev> <607766.rc5062928052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607766#discussion_r5062960847
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -328,6 +328,24 @@
>          ./ghc-define-undefined-elf-st-visibility.patch
>        ]
>  
> +      # Fixes cross-compilation, 9.12 won't get this fix

> Looking through the upstream MRs, it does not look like "9.12 won't get this fix" to me. It seems to have been merged for 9.10 already, the MR for 9.12 is still open.

See https://gitlab.haskell.org/ghc/ghc/-/work_items/27286#note_719171

> Does the same patch potentially apply to 9.10.3 and 9.14.2 as well, while new versions have not been released, yet?

9.14.2 already has the fix, I can try applying the patch to 9.10.3

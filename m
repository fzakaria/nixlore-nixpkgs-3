From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darcs: compile with ghc 8.8
Date: Fri, 17 Apr 2020 18:45:21 +0000
Message-ID: <84573.rc410406580@nixpkgs.nixlore.dev>
In-Reply-To: <84573.rc405197626@nixpkgs.nixlore.dev>
References: <84573@nixpkgs.nixlore.dev> <84573.rc405197626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84573#discussion_r410406580
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -45,6 +45,26 @@ self: super: {
> [...]
> +      sed -i -e 's/< *0.5/<1/' -e 's/< *2.13/<3/' -e 's/< *4.13/<5/' -e 's/< *1.3/<2/' darcs.cabal
> +      sed -i '/sDistHook = /,+14d' Setup.hs
> +      sed -i '/fail   = failSM/i instance MonadFail SM where' src/Darcs/Patch/ReadMonads.hs
> +      sed -i 's/fail \$/error $/' src/Darcs/Util/Tree/Monad.hs src/Darcs/Repository/Diff.hs src/Darcs/Patch/Prim/V1/Apply.hs
> +      sed -i 's/Monad m => PatchInfoAnd/MonadFail m => PatchInfoAnd/' src/Darcs/Patch/PatchInfoAnd.hs
> +      sed -i 's/fail /error /' src/Darcs/Patch/Depends.hs src/Darcs/Patch/Match.hs src/Darcs/Repository/Match.hs
> +      sed -i '/fail _ /i instance  MonadFail Perhaps where' src/Darcs/Patch/{,Prim}/V1/Commute.hs
> +    '';

Yes, please provide a patch for those changes. A patch fails with a recognizable error message once the new version of darcs comes out, whereas these commands might produce strange compiler failures 10 minutes into the build for all we know.

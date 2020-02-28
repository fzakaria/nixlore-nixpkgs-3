From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MissingH & json: fix builds
Date: Fri, 28 Feb 2020 15:59:26 +0000
Message-ID: <81294.rc385777362@nixpkgs.nixlore.dev>
In-Reply-To: <81294.rc385739040@nixpkgs.nixlore.dev>
References: <81294@nixpkgs.nixlore.dev> <81294.rc385739040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81294#discussion_r385777362
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -67,6 +67,8 @@ core-packages:
>  # comment saying "# LTS Haskell x.y". Any changes after that commend will be
>  # lost the next time `update-stackage.sh` runs.
>  default-package-overrides:
> +  # This was only intended for ghc-7.0.4, and has very old deps, one hidden behind a flag
> +  - MissingH ==1.4.2.0

*As I laid out in the commit message for the change*: 1.4.2.0 is superior because it doesn't depend on a version of `unix` that isn't available, and can't be jailbroken because `jailbreak-cabal` lacks the ability to remove version bounds that are hidden behind flags.

If you look at the actual changelog for 1.4.2.1 on hackage (https://hackage.haskell.org/package/MissingH-1.4.2.1/changelog), you can see that it specifically says:
```
1.4.2.1

    GHC 7.0 only compat release
```
With regards to whether or not it compiles...I tested it, it compiled (and allowed `ConfigFile` to compile as well).  I don't know what else to say?

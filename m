From: "illfygli" <illfygli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carp: unstable-2018-09-15 -> 0.3.0
Date: Sat, 07 Sep 2019 10:15:00 +0000
Message-ID: <68155.rc321963777@nixpkgs.nixlore.dev>
In-Reply-To: <68155.rc321961698@nixpkgs.nixlore.dev>
References: <68155@nixpkgs.nixlore.dev> <68155.rc321961698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68155#discussion_r321963777
X-GitHub-Login: illfygli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/carp/default.nix b/pkgs/development/compilers/carp/default.nix
> @@ -3,19 +3,20 @@
> [...]
>    };
>  
>    buildDepends = [ makeWrapper ];
>  
>    executableHaskellDepends = with haskellPackages; [
> -    HUnit blaze-markup blaze-html split cmdargs
> +    HUnit blaze-markup blaze-html split cmdargs ansi-terminal cmark
> +    edit-distance

I am new to Nix/NixOS, but the way I did it (after discovering that changing the revision caused the build to fail) was to check what changed in the `.cabal` file since the previous revision.

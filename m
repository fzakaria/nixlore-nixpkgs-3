From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carp: unstable-2018-09-15 -> 0.3.0
Date: Sat, 07 Sep 2019 08:56:59 +0000
Message-ID: <68155.rc321961698@nixpkgs.nixlore.dev>
In-Reply-To: <68155.patch.69eb150bf58f@nixpkgs.nixlore.dev>
References: <68155@nixpkgs.nixlore.dev> <68155.patch.69eb150bf58f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68155#discussion_r321961698
X-GitHub-Login: jluttine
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

Just curious to learn: How did you figure out what dependencies to add? And what would be a good way to check that this set of dependencies contains everything that's needed and nothing unnecessary? Is there any easy way for that?

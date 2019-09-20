From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk8: add `setJavaClassPath`-hook to jdk as well
Date: Fri, 20 Sep 2019 19:41:27 +0000
Message-ID: <69137.rc326776026@nixpkgs.nixlore.dev>
In-Reply-To: <69137.patch.19f88062a6d0@nixpkgs.nixlore.dev>
References: <69137@nixpkgs.nixlore.dev> <69137.patch.19f88062a6d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69137#discussion_r326776026
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/8.nix b/pkgs/development/compilers/openjdk/8.nix
> @@ -223,8 +223,9 @@ let
>        # Propagate the setJavaClassPath setup hook from the JRE so that
>        # any package that depends on the JRE has $CLASSPATH set up
>        # properly.
> -      mkdir -p $jre/nix-support
> +      mkdir -p {$out,$jre}/nix-support
>        printWords ${setJavaClassPath} > $jre/nix-support/propagated-build-inputs
> +      printWords ${setJavaClassPath} > $out/nix-support/propagated-build-inputs

You're absolutely right, that's even simpler! :+1:

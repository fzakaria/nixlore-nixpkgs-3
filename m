From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add pkgs.nixosTest
Date: Thu, 25 Oct 2018 13:51:11 +0000
Message-ID: <47684.rc228180844@nixpkgs.nixlore.dev>
In-Reply-To: <47684.rc228157473@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev> <47684.rc228157473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684#discussion_r228180844
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22068,6 +22068,57 @@ with pkgs;
> [...]
> +      test:
> +        let
> +          loadedTest = if builtins.typeOf test == "path"
> +                       then import test
> +                       else test;
> +          calledTest = if pkgs.lib.isFunction loadedTest
> +                       then callPackage loadedTest {}
> +                       else loadedTest;

This is desirable to be compatible with `testing.nix`/`makeTest` that people are used to.
Using a specific version ('the version') of `pkgs` is the point of this function. It's called as `pkgs.nixosTest`. If you want to use another `pkgs`, you call `otherPkgs.nixosTest` or do the deep import of `testing.nix` or similar that people have been doing.

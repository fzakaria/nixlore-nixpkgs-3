From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-packages: Add minimal benchDepends support
Date: Tue, 28 Feb 2017 07:01:50 +0000
Message-ID: <23235.rc103387973@nixpkgs.nixlore.dev>
In-Reply-To: <23235.patch.fdd9d7fe4c18@nixpkgs.nixlore.dev>
References: <23235@nixpkgs.nixlore.dev> <23235.patch.fdd9d7fe4c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23235#discussion_r103387973
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -13,6 +13,7 @@
>  , configureFlags ? []
>  , description ? ""
>  , doCheck ? !isCross && (stdenv.lib.versionOlder "7.4" ghc.version)
> +, doBench ? false

This option suggests to users that the build would run (or compile) the package's benchmarks, but in fact it does not. That feels a little counter-intuitive and misleading.

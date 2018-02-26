From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: Work around cross-compilation issue with gcc 7
Date: Mon, 26 Feb 2018 16:47:55 +0000
Message-ID: <35529.rc170657614@nixpkgs.nixlore.dev>
In-Reply-To: <35529.rc170442142@nixpkgs.nixlore.dev>
References: <35529@nixpkgs.nixlore.dev> <35529.rc170442142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35529#discussion_r170657614
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -133,7 +133,9 @@ let
>        sha256 = "072j491rpz2qx2sngbg4flqh4lx5865zyql7b9lqm6s1kknjdrh8";
>      };
>  
> -    nativeBuildInputs = [ buildPackages.stdenv.cc ];
> +    # Hacky! But not sure how else we can access a native-targeted gcc6
> +    # https://github.com/arsv/perl-cross/issues/60
> +    nativeBuildInputs = [ buildPackages.buildPackages.gcc6 ];

OK #35543 should now explain everything, but the short answer is this should be
```
depsBuildBuild = [ gcc6 ];
```
which, after elaborating the effect of `callPackage` splicing, is equivalentl to
```
depsBuildBuild = [ buildPackages.buildPackages.gcc6 ];
```

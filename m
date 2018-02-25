From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: Work around cross-compilation issue with gcc 7
Date: Sun, 25 Feb 2018 13:51:01 +0000
Message-ID: <35529.rc170453725@nixpkgs.nixlore.dev>
In-Reply-To: <35529.rc170442142@nixpkgs.nixlore.dev>
References: <35529@nixpkgs.nixlore.dev> <35529.rc170442142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35529#discussion_r170453725
X-GitHub-Login: shlevy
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

Ah, right, it was nativeBuildInputs. But even putting in depsBuildBuild, simple `buildPackages.gcc6` gives me a cross-compiler, I need the double `buildPackages` (which seems wrong).

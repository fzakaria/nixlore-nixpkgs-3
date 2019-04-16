From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcs: fix darwin build
Date: Tue, 16 Apr 2019 17:27:10 +0000
Message-ID: <59702.rc275909996@nixpkgs.nixlore.dev>
In-Reply-To: <59702.rc275899346@nixpkgs.nixlore.dev>
References: <59702@nixpkgs.nixlore.dev> <59702.rc275899346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59702#discussion_r275909996
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/rcs/default.nix b/pkgs/applications/version-management/rcs/default.nix
> @@ -10,9 +10,26 @@ stdenv.mkDerivation rec {
> [...]
> +      sha256 = "10zniqrd6xagf3q03i1vksl0vd9nla3qcj0840n3m8z6jd4aypcx";
> +    })
> +  ];
> +
>    doCheck = true;
>  
> -  NIX_CFLAGS_COMPILE = [ "-std=c99" ];
> +  NIX_CFLAGS_COMPILE = [ "-std=c99" ] ++ stdenv.lib.optional stdenv.cc.isClang "-Wno-error=format-security";

Yeah we should use hardeningDisable here

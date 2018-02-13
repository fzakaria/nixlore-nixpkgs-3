From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 13 Feb 2018 18:48:00 +0000
Message-ID: <34645.rc167963112@nixpkgs.nixlore.dev>
In-Reply-To: <34645.patch.2d772d52ae92@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.patch.2d772d52ae92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r167963112
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbfd/default.nix b/pkgs/development/libraries/libbfd/default.nix
> @@ -11,17 +11,20 @@ stdenv.mkDerivation rec {
> [...]
> +      url = "https://raw.githubusercontent.com/mxe/mxe/e1d4c144ee1994f70f86cf7fd8168fe69bd629c6/src/bfd-1-disable-subdir-doc.patch";
> +      sha256 = "0pzb3i74d1r7lhjan376h59a7kirw15j7swwm8pz3zy9lkdqkj6q";
> +    })
>    ];
>  
>    # We just want to build libbfd
> -  postPatch = ''
> +  postAutoreconf = ''

I'm not sure about this either? We are only building in the `bfd` subdirectory, so shouldn't need to autoreconf the outer stuff. I also don't think the hook is recursive and will properly descend either.

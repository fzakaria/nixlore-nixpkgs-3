From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.0.a51 -> 2.1.0
Date: Fri, 16 Jun 2017 15:52:45 +0000
Message-ID: <26633.rc122474225@nixpkgs.nixlore.dev>
In-Reply-To: <26633.rc122428424@nixpkgs.nixlore.dev>
References: <26633@nixpkgs.nixlore.dev> <26633.rc122428424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26633#discussion_r122474225
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faust2.nix b/pkgs/applications/audio/faust/faust2.nix
> @@ -194,8 +196,8 @@ let
>          # export parts of the build environment
>          for script in "$out"/bin/*; do
>            wrapProgram "$script" \
> -            --set FAUSTLIB "${faust}/lib/faust" \
> -            --set FAUST_LIB_PATH "${faust}/lib/faust" \
> +            --set FAUSTLIB "${faust}/share/faust" \

FAUSTLIB is mainly (afaik) for .cpp files that the compiler combines with the generated code to create the final product.

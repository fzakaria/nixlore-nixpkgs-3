From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: get rid of platforms.allBut
Date: Wed, 14 Mar 2018 22:43:19 +0000
Message-ID: <36985.rc174632652@nixpkgs.nixlore.dev>
In-Reply-To: <36985.rc174537597@nixpkgs.nixlore.dev>
References: <36985@nixpkgs.nixlore.dev> <36985.rc174537597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36985#discussion_r174632652
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ahoviewer/default.nix b/pkgs/applications/graphics/ahoviewer/default.nix
> @@ -37,7 +37,9 @@ stdenv.mkDerivation rec {
>      description = "A GTK2 image viewer, manga reader, and booru browser";
>      maintainers = with maintainers; [ skrzyp xzfc ];
>      license = licenses.mit;
> -    platforms = platforms.allBut [ "darwin" "cygwin" ];
> +    # Unintentionally not working on Darwin:
> +    # https://github.com/ahodesuka/ahoviewer/issues/63

https://github.com/ahodesuka/ahoviewer/issues/62 wow I incremented it somehow?

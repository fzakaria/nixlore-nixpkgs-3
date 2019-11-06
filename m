From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix package metadata like version and homepage
Date: Wed, 06 Nov 2019 21:15:26 +0000
Message-ID: <72922.rc343331101@nixpkgs.nixlore.dev>
In-Reply-To: <72922.rc343303335@nixpkgs.nixlore.dev>
References: <72922@nixpkgs.nixlore.dev> <72922.rc343303335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72922#discussion_r343331101
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
> @@ -81,7 +81,9 @@ rec {
>      });            
>    
>    xmlmirror = pkgs.buildEmscriptenPackage rec {
> -    name = "xmlmirror";
> +    name = "${pname}-${version}";

It doesn't. https://github.com/NixOS/nixpkgs/issues/72907

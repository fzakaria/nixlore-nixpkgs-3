From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix package metadata like version and homepage
Date: Wed, 06 Nov 2019 20:09:12 +0000
Message-ID: <72922.rc343303335@nixpkgs.nixlore.dev>
In-Reply-To: <72922.patch.61de71343f5f@nixpkgs.nixlore.dev>
References: <72922@nixpkgs.nixlore.dev> <72922.patch.61de71343f5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72922#discussion_r343303335
X-GitHub-Login: jtojnar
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

We should just use `pname` in the expression below and drop this, if `buildEmscriptenPackage` allows.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix package metadata like version and homepage
Date: Wed, 06 Nov 2019 21:37:56 +0000
Message-ID: <72922.rc343341138@nixpkgs.nixlore.dev>
In-Reply-To: <72922.rc343303335@nixpkgs.nixlore.dev>
References: <72922@nixpkgs.nixlore.dev> <72922.rc343303335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72922#discussion_r343341138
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

That is just the `name` variables in the expression below. `buildEmscriptenPackage` does support `pname` + `version`:

https://github.com/NixOS/nixpkgs/blob/4835c83e3a1a855015fdeb2b236b03d70c490110/pkgs/development/em-modules/generic/default.nix#L13-L14

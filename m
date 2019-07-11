From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] most: 5.0.0a -> 5.1.0
Date: Thu, 11 Jul 2019 16:08:12 +0000
Message-ID: <64516.rc302627148@nixpkgs.nixlore.dev>
In-Reply-To: <64516.rc302625579@nixpkgs.nixlore.dev>
References: <64516@nixpkgs.nixlore.dev> <64516.rc302625579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64516#discussion_r302627148
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/most/default.nix b/pkgs/tools/misc/most/default.nix
> @@ -1,11 +1,12 @@
>  { stdenv, fetchurl, slang, ncurses }:
>  
> -stdenv.mkDerivation {
> -  name = "most-5.0.0a";
> +stdenv.mkDerivation rec {
> +  pname = "most";
> +  version = "5.1.0";

probably want to do
```
makeFlags = [
  "DOC_DIR=${placeholder ''doc''}/share/doc/most"
];
```

so they can just get installed there too.

##### found after inspecting makefiles

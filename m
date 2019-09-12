From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prayer: fix broken build
Date: Thu, 12 Sep 2019 16:08:35 +0000
Message-ID: <68590.rc323826906@nixpkgs.nixlore.dev>
In-Reply-To: <68590.patch.1fca7a89617d@nixpkgs.nixlore.dev>
References: <68590@nixpkgs.nixlore.dev> <68590.patch.1fca7a89617d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68590#discussion_r323826906
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/prayer/default.nix b/pkgs/servers/prayer/default.nix
> @@ -12,7 +12,18 @@ stdenv.mkDerivation rec {
>      sha256 = "135fjbxjn385b6cjys6qhbwfw61mdcl2akkll4jfpdzfvhbxlyda";
>    };
>  
> -  patches = [ ./install.patch ];
> +  patches = [
> +    ./install.patch
> +    (fetchpatch {

Please add comments as to why we need the patches, what did they fix?

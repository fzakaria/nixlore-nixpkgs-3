From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: fix crosscompilation
Date: Thu, 09 May 2019 16:24:37 +0000
Message-ID: <61128.rc282563027@nixpkgs.nixlore.dev>
In-Reply-To: <61128.patch.0b5a5c52d6ac@nixpkgs.nixlore.dev>
References: <61128@nixpkgs.nixlore.dev> <61128.patch.0b5a5c52d6ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61128#discussion_r282563027
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/lighttpd/default.nix b/pkgs/servers/http/lighttpd/default.nix
> @@ -45,6 +47,7 @@ stdenv.mkDerivation rec {
>                  ++ stdenv.lib.optional enableExtendedAttrs "--with-attr";
>  
>    preConfigure = ''
> +    export PATH=$PATH:${pcre.dev}/bin

I think we can avoid this by putting pcre.dev in nativeBuildInputs

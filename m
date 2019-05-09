From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: fix crosscompilation
Date: Thu, 09 May 2019 16:47:55 +0000
Message-ID: <61128.rc282571970@nixpkgs.nixlore.dev>
In-Reply-To: <61128.rc282563027@nixpkgs.nixlore.dev>
References: <61128@nixpkgs.nixlore.dev> <61128.rc282563027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61128#discussion_r282571970
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/lighttpd/default.nix b/pkgs/servers/http/lighttpd/default.nix
> @@ -45,6 +47,7 @@ stdenv.mkDerivation rec {
>                  ++ stdenv.lib.optional enableExtendedAttrs "--with-attr";
>  
>    preConfigure = ''
> +    export PATH=$PATH:${pcre.dev}/bin

it should also be `dev` by default? Just put `pcre` in both `buildInputs` and `nativeBuildInputs`. No `PATH` by hand, and no `.dev` by hand.

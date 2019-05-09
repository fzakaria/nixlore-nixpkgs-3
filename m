From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: fix crosscompilation
Date: Thu, 09 May 2019 17:08:10 +0000
Message-ID: <61128.rc282579390@nixpkgs.nixlore.dev>
In-Reply-To: <61128.rc282563027@nixpkgs.nixlore.dev>
References: <61128@nixpkgs.nixlore.dev> <61128.rc282563027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61128#discussion_r282579390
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

Oh it's `*-config` hell. See https://github.com/NixOS/nixpkgs/issues/51176 .

OK what you did is fine, but add a comment explaining that. Also, it's build and host platform, not host and target platform for this. At least it's a bash script not real executable so we can run it at all.

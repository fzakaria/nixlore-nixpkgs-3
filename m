From: "deadloko" <deadloko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighttpd: fix crosscompilation
Date: Thu, 09 May 2019 17:02:05 +0000
Message-ID: <61128.rc282577258@nixpkgs.nixlore.dev>
In-Reply-To: <61128.rc282563027@nixpkgs.nixlore.dev>
References: <61128@nixpkgs.nixlore.dev> <61128.rc282563027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61128#discussion_r282577258
X-GitHub-Login: deadloko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/lighttpd/default.nix b/pkgs/servers/http/lighttpd/default.nix
> @@ -45,6 +47,7 @@ stdenv.mkDerivation rec {
>                  ++ stdenv.lib.optional enableExtendedAttrs "--with-attr";
>  
>    preConfigure = ''
> +    export PATH=$PATH:${pcre.dev}/bin

Thing is `pcre.dev` provides `pcre-config`, which is bash script that's needed to configure script, and we need target version. If i put it to nativeBuildInputs it will gladly cofigure, but at compile time it will try and fail to link it against host pcre library.

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib-networking: Fix glib-networking for macOS
Date: Sat, 06 Jan 2018 05:52:57 +0000
Message-ID: <33459.rc160018592@nixpkgs.nixlore.dev>
In-Reply-To: <33459@nixpkgs.nixlore.dev>
References: <33459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33459#discussion_r160018592
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
> @@ -12,22 +12,47 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ dbus networkmanager spidermonkey_38 pcre python2 python3 ];
> +  buildInputs = [ dbus pcre python2 python3 ]
> +   ++ lib.optionals stdenv.isLinux [ networkmanager spidermonkey_38 ]
> +   ++ lib.optional stdenv.isDarwin zlib;
>  
>    preConfigure = ''
>      cmakeFlagsArray+=(
>        "-DWITH_MOZJS=ON"

How does this flag work when we do not provide spidermonkey?

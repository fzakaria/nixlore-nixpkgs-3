From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mbedtls: cmake&ninja, threading, clean-up; hiawatha: options, Nix mbedtls
Date: Tue, 19 Jun 2018 17:04:36 +0000
Message-ID: <41722.rc196505588@nixpkgs.nixlore.dev>
In-Reply-To: <41722.rc194234410@nixpkgs.nixlore.dev>
References: <41722@nixpkgs.nixlore.dev> <41722.rc194234410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41722#discussion_r196505588
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mbedtls/default.nix b/pkgs/development/libraries/mbedtls/default.nix
> @@ -10,47 +19,19 @@ stdenv.mkDerivation rec {
> [...]
> -  ];
> -
> -  installFlags = [
> -    "DESTDIR=\${out}"
> -  ];
> -
> -  postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
> -    install_name_tool -change libmbedcrypto.dylib $out/lib/libmbedcrypto.dylib $out/lib/libmbedtls.dylib

My addition was the `DLEXT=dylib` part only. If extension is `.so`, some programs cannot find library on darwin. So I added it.

The contents of `postInstall` was I think added in  #20940.

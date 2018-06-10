From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mbedtls: cmake&ninja, threading, clean-up; hiawatha: options, Nix mbedtls
Date: Sun, 10 Jun 2018 13:52:31 +0000
Message-ID: <41722.rc194257933@nixpkgs.nixlore.dev>
In-Reply-To: <41722.rc194234410@nixpkgs.nixlore.dev>
References: <41722@nixpkgs.nixlore.dev> <41722.rc194234410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41722#discussion_r194257933
X-GitHub-Login: jtojnar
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

I think the fixes are there primarily for the consumers of the library

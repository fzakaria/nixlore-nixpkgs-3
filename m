From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mbedtls: cmake&ninja, threading, clean-up; hiawatha: options, Nix mbedtls
Date: Sun, 10 Jun 2018 09:06:49 +0000
Message-ID: <41722.rc194250669@nixpkgs.nixlore.dev>
In-Reply-To: <41722.rc194234410@nixpkgs.nixlore.dev>
References: <41722@nixpkgs.nixlore.dev> <41722.rc194234410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41722#discussion_r194250669
X-GitHub-Login: Anton-Latukha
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

@Mic92 Good day!

Long story short.
I migrate mbed TLS to officially supported CMake.

Mostly Linux and Mac builds seems to be clean.

Please say your toughs on these changes that undo also `positInstalls` from [commit](https://github.com/NixOS/nixpkgs/commit/c7577fa1c3aab76f20c5798948f9448c33cb3ae6).

I can not find way to text macOS, or get a bundle of builded by bot `/nix/store/csyz7nid4zkf766z9djsxspx4b6cafnd-mbedtls-2.10.0` to investigate.

So, please say your thoughts on these changes.

From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mbedtls: cmake&ninja, threading, clean-up; hiawatha: options, Nix mbedtls
Date: Sun, 24 Jun 2018 18:16:35 +0000
Message-ID: <41722.rc197648366@nixpkgs.nixlore.dev>
In-Reply-To: <41722.rc194234410@nixpkgs.nixlore.dev>
References: <41722@nixpkgs.nixlore.dev> <41722.rc194234410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41722#discussion_r197648366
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

Summary: We decided that this clean-up of code is legitimate, so it stays.

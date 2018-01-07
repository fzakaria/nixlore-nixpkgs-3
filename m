From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib-networking: Fix glib-networking for macOS
Date: Sun, 07 Jan 2018 14:17:58 +0000
Message-ID: <33459.rc160050705@nixpkgs.nixlore.dev>
In-Reply-To: <33459@nixpkgs.nixlore.dev>
References: <33459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33459#discussion_r160050705
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
> @@ -12,22 +12,34 @@ stdenv.mkDerivation rec {
> [...]
> +     zlib
> +     darwin.apple_sdk.frameworks.SystemConfiguration
> +  ];
> +
> +  cmakeFlags = lib.optional stdenv.isLinux "-DWITH_MOZJS=ON"
> +    ++ lib.optionals stdenv.isDarwin [
> +      "-DWITH_WEBKIT=OFF"
> +      "-DWITH_WEBKIT3=OFF"

This is not used with this patch, is it?

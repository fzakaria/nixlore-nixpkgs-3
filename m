From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl: 1.1.0 -> 1.1.1
Date: Tue, 11 Sep 2018 20:41:17 +0000
Message-ID: <46524.rc216814827@nixpkgs.nixlore.dev>
In-Reply-To: <46524.patch.9cef3ee98551@nixpkgs.nixlore.dev>
References: <46524@nixpkgs.nixlore.dev> <46524.patch.9cef3ee98551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46524#discussion_r216814827
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/powerline-rs/default.nix b/pkgs/tools/misc/powerline-rs/default.nix
> @@ -15,7 +15,7 @@ rustPlatform.buildRustPackage rec {
>    cargoSha256 = "184s432a6damzvl0lv6jar1iml9dq60r190aqjy44lcg938981zc";
>  
>    nativeBuildInputs = [ pkgconfig file perl cmake curl ];
> -  buildInputs = [ openssl_1_1_0 libssh2 libgit2 libzip ] ++ lib.optional stdenv.isDarwin Security;
> +  buildInputs = [ openssl_1_1 libssh2 libgit2 libzip ] ++ lib.optional stdenv.isDarwin Security;

Please replace this with `openssl` too.

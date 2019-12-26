From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-flamegraph: fix runtime dep: linux-perf
Date: Thu, 26 Dec 2019 10:57:55 +0000
Message-ID: <76313.rc361430993@nixpkgs.nixlore.dev>
In-Reply-To: <76313.rc361425529@nixpkgs.nixlore.dev>
References: <76313@nixpkgs.nixlore.dev> <76313.rc361425529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76313#discussion_r361430993
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cargo-flamegraph/default.nix b/pkgs/development/tools/cargo-flamegraph/default.nix
> @@ -15,11 +15,17 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  nativeBuildInputs = lib.optionals stdenv.isLinux [ makeWrapper ];
> +  buildInputs = lib.optionals stdenv.isDarwin [
>      Security
>    ];
>  
> -  meta = with stdenv.lib; {
> +  postFixup = lib.optionalString stdenv.isLinux ''
> +    wrapProgram $out/bin/cargo-flamegraph \

Fixed.

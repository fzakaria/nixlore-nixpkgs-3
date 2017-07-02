From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: Provide unpacked source tree derivation for use in tools
Date: Sun, 02 Jul 2017 02:21:15 +0000
Message-ID: <27026.rc125172326@nixpkgs.nixlore.dev>
In-Reply-To: <27026.rc125170889@nixpkgs.nixlore.dev>
References: <27026@nixpkgs.nixlore.dev> <27026.rc125170889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27026#discussion_r125172326
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -56,7 +56,18 @@ stdenv.mkDerivation {
> [...]
> +    unpackedSrc = stdenv.mkDerivation {
> +      name = "rust-src-${version}";
> +      inherit src;
> +      installPhase = ''
> +        mkdir -p $out
> +        cp -r . $out/
> +      '';
> +      phases = [ "unpackPhase" "installPhase" ];

Fixed

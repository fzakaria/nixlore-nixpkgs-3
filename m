From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: Provide unpacked source tree derivation for use in tools
Date: Sat, 01 Jul 2017 23:35:50 +0000
Message-ID: <27026.rc125170889@nixpkgs.nixlore.dev>
In-Reply-To: <27026.patch.0d860e52699b@nixpkgs.nixlore.dev>
References: <27026@nixpkgs.nixlore.dev> <27026.patch.0d860e52699b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27026#discussion_r125170889
X-GitHub-Login: 0xABAB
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

Various people don't like setting phases like this. You can skip a phase by setting it to ":" (a command which does the same as the command true).

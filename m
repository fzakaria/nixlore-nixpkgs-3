From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add BAP to nixpkgs
Date: Mon, 03 Apr 2017 07:26:22 +0000
Message-ID: <24586.rc109353087@nixpkgs.nixlore.dev>
In-Reply-To: <24586.patch.7171d16fd40e@nixpkgs.nixlore.dev>
References: <24586@nixpkgs.nixlore.dev> <24586.patch.7171d16fd40e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24586#discussion_r109353087
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/bap/default.nix b/pkgs/development/ocaml-modules/bap/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  configureFlags = "--enable-everything --enable-tests ${disableIda} --with-llvm-config=${llvm_38}/bin/llvm-config";
> +
> +  BAPBUILDFLAGS = "-j $(NIX_BUILD_CORES)";
> +
> +  meta = with stdenv.lib; {
> +    description = "Platform for binary analysis. It is written in OCaml, but can be used from other languages.";
> +    homepage = https://github.com/BinaryAnalysisPlatform/bap/;
> +    license = licenses.mit;

Do you want to maintain this package?

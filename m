From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa_noglu: fix build
Date: Mon, 24 Dec 2018 21:52:06 +0000
Message-ID: <52772.rc243859605@nixpkgs.nixlore.dev>
In-Reply-To: <52772.rc243846894@nixpkgs.nixlore.dev>
References: <52772@nixpkgs.nixlore.dev> <52772.rc243846894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52772#discussion_r243859605
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -46,6 +46,13 @@ let
>      optionals stdenv.isLinux (if (stdenv.isAarch32 || stdenv.isAarch64)
>      then []
>      else ["intel"] ++ lib.optional enableRadv "radeon");
> +  llvm = llvmPackages.llvm.override {

Since mesa is a common package many users will end up with two llvm versions.
For that reason, I would propose to include that target by default.

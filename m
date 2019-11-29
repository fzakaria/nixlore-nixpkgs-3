From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/build-support/trivial-builders: add runCommandLocal
Date: Fri, 29 Nov 2019 15:36:26 +0000
Message-ID: <74642.rc352180533@nixpkgs.nixlore.dev>
In-Reply-To: <74642.patch.4c527d107f5f@nixpkgs.nixlore.dev>
References: <74642@nixpkgs.nixlore.dev> <74642.patch.4c527d107f5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74642#discussion_r352180533
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -21,10 +27,26 @@ rec {
> [...]
> -  runCommandCC = runCommand' stdenv;
> +  runCommandLocal = runCommandNoCCLocal;
> +
> +  runCommandNoCC = runCommand' false stdenvNoCC;
> +  runCommandNoCCLocal = runCommand' true stdenvNoCC;
> +
> +  runCommandCC = runCommand' false stdenv;
> +  runCommandCCLocal = runCommand' true stdenv;

Let's get these documented: https://nixos.org/nixpkgs/manual/#chap-trivial-builders

From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sat, 14 Jan 2017 01:29:56 +0000
Message-ID: <21268.rc96103782@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc96101481@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc96101481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96103782
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -98,7 +101,10 @@ in rec {
>        };
>  
>      in {
> -      inherit system platform crossSystem config;
> +      buildPlatform = localSystem;
> +      hostPlatform = localSystem;
> +      targetPlatform = localSystem;

Nope. Darwin itself is never cross compiling, see the assert at the top. When `stdenv/cross/default.nix` recurs to solve for the native bootstrap with which to extend, it should take care of this.

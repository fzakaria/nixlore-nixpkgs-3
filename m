From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sun, 15 Jan 2017 21:56:40 +0000
Message-ID: <21268.rc96148780@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc96101434@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc96101434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r96148780
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/custom/default.nix b/pkgs/stdenv/custom/default.nix
> @@ -15,7 +15,10 @@ in bootStages ++ [
>  
>    # Additional stage, built using custom stdenv
>    (vanillaPackages: {
> -    inherit system platform crossSystem config;
> +    buildPlatform = localSystem;
> +    hostPlatform = localSystem;
> +    targetPlatform = localSystem;

It took me a second, but this is right. `crossSystem` is asserted to be null, and the `*Platforms` must always be non-null.

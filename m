From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Tue, 28 Aug 2018 22:37:01 +0000
Message-ID: <45717.rc213494570@nixpkgs.nixlore.dev>
In-Reply-To: <45717.rc213490739@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev> <45717.rc213490739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#discussion_r213494570
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/bootstrap.nix b/pkgs/development/compilers/rust/bootstrap.nix
> @@ -16,19 +16,19 @@ let
> [...]
> -    else if stdenv.system == "i686-darwin"
> +    else if stdenv.hostPlatform.system == "i686-darwin"
>      then "i686-apple-darwin"
> -    else if stdenv.system == "x86_64-darwin"
> +    else if stdenv.hostPlatform.system == "x86_64-darwin"
>      then "x86_64-apple-darwin"
> -    else throw "missing bootstrap url for platform ${stdenv.system}";
> +    else throw "missing bootstrap url for platform ${stdenv.hostPlatform.system}";

just remember target platform is "bad", and then 99% of cases are handled by that process of elimination, since "build" vs "not-build" is easy enough.

From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Tue, 28 Aug 2018 22:18:15 +0000
Message-ID: <45717.rc213490739@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#discussion_r213490739
X-GitHub-Login: LnL7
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

@Ericson2314 Ah I think I know why I was confused about it now, this is an example of a binary tarball, there's no build steps except patching binaries. This and any other cases like it should be using targetPlatform, right?

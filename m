From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Wed, 04 Jan 2017 18:56:03 +0000
Message-ID: <21268.rc94642330@nixpkgs.nixlore.dev>
In-Reply-To: <21268.rc94631079@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.rc94631079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r94642330
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/booter.nix b/pkgs/stdenv/booter.nix
> @@ -0,0 +1,69 @@
> [...]
> +        args_ = stageFun finalSoFar;
> +        selfBuild = args_.selfBuild or true;
> +        args = lib.attrsets.filterAttrs (k: _: k != "selfBuild") args_;
> +        inherit (args) stdenv;
> +        self = allPackages (args // {
> +          buildPackages =
> +            if selfBuild
> +            then self.overridePackages buildWrappers

I tried to explain in the comments above, but could probably be clearer :). I only want `buildPackages` to have the build wrappers, as those wrappers are not needed at runtime, ever. Due to laziness, only one `overridePackages` call is ever evaluated.

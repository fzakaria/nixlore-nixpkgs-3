From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Wed, 04 Jan 2017 17:56:22 +0000
Message-ID: <21268.rc94631079@nixpkgs.nixlore.dev>
In-Reply-To: <21268.patch.e68f1802e415@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev> <21268.patch.e68f1802e415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#discussion_r94631079
X-GitHub-Login: nbp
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

Why do you need to use `overridePackages` and `allPackages`?  If you are abale to overridePackages, you already got the the fix-point of `allPackages` / `overridePackages`, why do you need it twice?

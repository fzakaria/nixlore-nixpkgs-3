From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impureUseNativeOptimizations: add stdenv adapter
Date: Thu, 12 Apr 2018 22:22:45 +0000
Message-ID: <37600.rc181239209@nixpkgs.nixlore.dev>
In-Reply-To: <37600.patch.15bfee85f352@nixpkgs.nixlore.dev>
References: <37600@nixpkgs.nixlore.dev> <37600.patch.15bfee85f352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37600#discussion_r181239209
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -210,4 +210,16 @@ rec {
> [...]
> +
> +     WARNING: this breaks purity! */
> +  impureUseNativeOptimizations = stdenv: stdenv //
> +    { mkDerivation = args: stdenv.mkDerivation (args // {
> +        NIX_CFLAGS_COMPILE = toString (args.NIX_CFLAGS_COMPILE or "") + " -march=native";
> +        NIX_ENFORCE_NO_NATIVE = false;
> +      });
> +    };

`preferLocalBuild = true;` seems to be appropriate.

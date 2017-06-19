From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: refactor: build packages per Erlang/OTP version.
Date: Mon, 19 Jun 2017 17:33:58 +0000
Message-ID: <26668.rc122772815@nixpkgs.nixlore.dev>
In-Reply-To: <26668.patch.7797e1a1dda6@nixpkgs.nixlore.dev>
References: <26668@nixpkgs.nixlore.dev> <26668.patch.7797e1a1dda6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26668#discussion_r122772815
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/lib.nix b/pkgs/development/beam-modules/lib.nix
> @@ -12,6 +12,15 @@ rec {
> [...]
>    callPackage = callPackageWith pkgs;
>  
> +  /* Erlang/OTP-specific version retrieval, returns 19 for OTP R19 */
> +  getVersion = x:
> +   let
> +     parse = drv: (builtins.parseDrvName drv).version;
> +   in builtins.replaceStrings ["B" "-"] ["." "."] (
> +      if stdenv.lib.isString x

doesn't really matter, but `isString` is a builtin so you don't need stdenv.lib.

From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: refactor: build packages per Erlang/OTP version.
Date: Mon, 19 Jun 2017 17:57:03 +0000
Message-ID: <26668.rc122778721@nixpkgs.nixlore.dev>
In-Reply-To: <26668.rc122772815@nixpkgs.nixlore.dev>
References: <26668@nixpkgs.nixlore.dev> <26668.rc122772815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26668#discussion_r122778721
X-GitHub-Login: gleber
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

I get this:

~/c/nixpkgs ❯❯❯ nix-build --show-trace -A beam.packages.erlangR18.elixir  /home/gleber/code/nixpkgs

error: while evaluating ‘versionAtLeast’ at /home/gleber/code/nixpkgs/lib/strings.nix:363:24, called from /home/gleber/code/nixpkgs/pkgs/development/beam-modules/default.nix:40:21:
while evaluating ‘versionOlder’ at /home/gleber/code/nixpkgs/lib/strings.nix:351:22, called from /home/gleber/code/nixpkgs/lib/strings.nix:363:29:
while evaluating ‘callPackageWith’ at /home/gleber/code/nixpkgs/lib/customisation.nix:95:35, called from /home/gleber/code/nixpkgs/pkgs/development/beam-modules/default.nix:6:9:
while evaluating ‘makeOverridable’ at /home/gleber/code/nixpkgs/lib/customisation.nix:54:24, called from /home/gleber/code/nixpkgs/lib/customisation.nix:99:8:
undefined variable ‘isString’ at /home/gleber/code/nixpkgs/pkgs/development/beam-modules/lib.nix:20:10

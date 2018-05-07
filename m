From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Modular setup hooks
Date: Mon, 07 May 2018 19:33:56 +0000
Message-ID: <40139.rc186525223@nixpkgs.nixlore.dev>
In-Reply-To: <40139.rc186522267@nixpkgs.nixlore.dev>
References: <40139@nixpkgs.nixlore.dev> <40139.rc186522267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40139#discussion_r186525223
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -190,7 +190,12 @@ stdenv.mkDerivation {
> [...]
>    depsTargetTargetPropagated = extraPackages;
>  
> -  setupHook = ./setup-hook.sh;
> +  wrapperName = "BINTOOLS_WRAPPER";
> +
> +  setupHooks = [
> +    ../setup-hooks/role.bash
> +    ./setup-hook.sh

@matthewbauer well it still needs to be part of the derivation closure which means extra hoops anyways.

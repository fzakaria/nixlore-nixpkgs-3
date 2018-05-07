From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Modular setup hooks
Date: Mon, 07 May 2018 19:22:59 +0000
Message-ID: <40139.rc186522267@nixpkgs.nixlore.dev>
In-Reply-To: <40139.patch.8b0fce8cb101@nixpkgs.nixlore.dev>
References: <40139@nixpkgs.nixlore.dev> <40139.patch.8b0fce8cb101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40139#discussion_r186522267
X-GitHub-Login: matthewbauer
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

Could we just source this in the setup-hook.sh? That would mean we shouldn't need to add the setupHooks logic (yet).

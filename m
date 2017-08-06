From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update cargo builder to fetch registry dynamically.
Date: Sun, 06 Aug 2017 17:23:45 +0000
Message-ID: <27964.rc131548032@nixpkgs.nixlore.dev>
In-Reply-To: <27964.rc131544967@nixpkgs.nixlore.dev>
References: <27964@nixpkgs.nixlore.dev> <27964.rc131544967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27964#discussion_r131548032
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -28,11 +24,11 @@ let
> [...]
>  in stdenv.mkDerivation (args // {
> -  inherit cargoDeps rustRegistry;
> +  inherit cargoDeps;
>  
>    patchRegistryDeps = ./patch-registry-deps;
>  
> -  buildInputs = [ git rust.cargo rust.rustc ] ++ buildInputs;
> +  buildInputs = [ git rust.cargo rust.rustc strace ] ++ buildInputs;

I usually use sysdig for those cases as I don't need to modify the environment.

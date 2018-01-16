From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Tue, 16 Jan 2018 08:34:40 +0000
Message-ID: <33903.rc161687314@nixpkgs.nixlore.dev>
In-Reply-To: <33903.patch.f478fa5aa010@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev> <33903.patch.f478fa5aa010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#discussion_r161687314
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -10,44 +10,82 @@
> [...]
> +    inherit generatedPackages;
> +    inherit (stdenv.lib) maintainers;
> +
> +  wrapLua = callPackage ../development/interpreters/lua-5/wrap-lua.nix {inherit lua; inherit (pkgs) makeSetupHook makeWrapper; };
>  
>    #define build lua package function
> -  buildLuaPackage = callPackage ../development/lua-modules/generic lua;
> +  buildLuaPackage = with pkgs.lib; makeOverridable( callPackage ../development/interpreters/lua-5/mk-lua-package.nix {

Maybe name the file also `build-lua-package.nix` for consistency.

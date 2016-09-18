From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awesome: fix LUA_PATH for luaModules
Date: Sun, 18 Sep 2016 16:57:51 +0000
Message-ID: <18693.rc79310091@nixpkgs.nixlore.dev>
In-Reply-To: <18693.patch.0a42f98eac52@nixpkgs.nixlore.dev>
References: <18693@nixpkgs.nixlore.dev> <18693.patch.0a42f98eac52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18693#discussion_r79310091
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/awesome.nix b/nixos/modules/services/x11/window-managers/awesome.nix
> @@ -6,7 +6,8 @@ let
>  
>    cfg = config.services.xserver.windowManager.awesome;
>    awesome = cfg.package;
> -
> +  inherit (pkgs.luaPackages) getLuaPath getLuaCPath;
> +  joinLuaEnv = type: modules: pkgs.stdenv.lib.concatStringsSep ";" (map type modules);

Use `lib` directly. (without `pkgs.stdenv`).

I also would inline this function.

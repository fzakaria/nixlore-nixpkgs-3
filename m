From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] luaPackages.luv: cleanup build
Date: Thu, 27 Feb 2020 11:08:33 +0000
Message-ID: <80528.rc385059645@nixpkgs.nixlore.dev>
In-Reply-To: <80528.rc384202200@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev> <80528.rc384202200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528#discussion_r385059645
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -99,6 +99,51 @@ with self; {
>  
>    luarocks-nix = callPackage ../development/tools/misc/luarocks/luarocks-nix.nix { };
>  
> +  luv = pkgs.stdenv.mkDerivation rec {

I had the same issue with `rocksSubdir` when I tried, I forgot to push the fix will do soon. I am glad you found out the issues about luarocks + cmake issues, since it means the issue I created is a duplicate but also a shared concern.
I believe for now, while waiting for proper luarocks + cmake support (either via a luarocks fix or we can hack a cmake wrapper with our cmakeFlags and have luarocks call it), we should aim at minimizing changes. Thus I encourage the approach of adjusting the sed -i as you did.
Looks to me that the error you have might be because SHAREDLIBS_INSTALL_INC_DIR is empty ?

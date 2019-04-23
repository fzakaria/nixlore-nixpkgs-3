From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordgrinder: Fix build
Date: Tue, 23 Apr 2019 20:34:23 +0000
Message-ID: <60122.rc277859910@nixpkgs.nixlore.dev>
In-Reply-To: <60122.patch.45841f55d0cb@nixpkgs.nixlore.dev>
References: <60122@nixpkgs.nixlore.dev> <60122.patch.45841f55d0cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60122#discussion_r277859910
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wordgrinder/default.nix b/pkgs/applications/office/wordgrinder/default.nix
> @@ -41,8 +41,6 @@ stdenv.mkDerivation rec {
>    # Binaries look for LuaFileSystem library (lfs.so) at runtime
>    postInstall = ''
>      wrapProgram $out/bin/wordgrinder --set LUA_CPATH "${lua52Packages.luafilesystem}/lib/lua/5.2/lfs.so";
> -  '' + stdenv.lib.optionalString stdenv.isLinux ''
> -    wrapProgram $out/bin/xwordgrinder --set LUA_CPATH "${lua52Packages.luafilesystem}/lib/lua/5.2/lfs.so";

With the suggested change above, it should build with X support again.

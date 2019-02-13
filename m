From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Lua: autogenerate some more packages
Date: Wed, 13 Feb 2019 08:00:53 +0000
Message-ID: <55680.rc256280062@nixpkgs.nixlore.dev>
In-Reply-To: <55680.rc256278612@nixpkgs.nixlore.dev>
References: <55680@nixpkgs.nixlore.dev> <55680.rc256278612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55680#discussion_r256280062
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
> @@ -326,6 +366,76 @@ lua-term = buildLuarocksPackage {
> [...]
> +
> +   src =  fetchgit ( removeAttrs (builtins.fromJSON ''{
> +  "url": "git://github.com/LuaDist/luabitop.git",
> +  "rev": "81bb23b0e737805442033535de8e6d204d0e5381",
> +  "date": "2013-02-18T16:36:42+01:00",
> +  "sha256": "0lsc556hlkddjbmcdbg7wc2g55bfy743p8ywdzl8x7kk847r043q",
> +  "fetchSubmodules": true
> +}

I didn't want to write my own tool so I use the output of `nix-prefetch-url/git`. This is my cry out for help:
https://discourse.nixos.org/t/generate-nix-code-to-fetch-package-from-url/1941

Anyway as this is generated, it's easy to fix afterwards, luarocks-nix is a huge mess now I would need to remove all the comments first so that others can fix it. I would also like to have everything sorted alphabetically as well.

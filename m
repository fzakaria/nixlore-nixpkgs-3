From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Lua: autogenerate some more packages
Date: Wed, 13 Feb 2019 08:21:18 +0000
Message-ID: <55680.rc256285423@nixpkgs.nixlore.dev>
In-Reply-To: <55680.rc256278612@nixpkgs.nixlore.dev>
References: <55680@nixpkgs.nixlore.dev> <55680.rc256278612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55680#discussion_r256285423
X-GitHub-Login: 7c6f434c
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

Nope, not an immediate problem, just a thing to keep in mind.

I wonder if this file would get better or worse from just feeding through `indent`.

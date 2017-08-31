From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat-matrix-bridge: init at 2017-03-28
Date: Thu, 31 Aug 2017 09:48:31 +0000
Message-ID: <28738.rc136292042@nixpkgs.nixlore.dev>
In-Reply-To: <28738.rc136129274@nixpkgs.nixlore.dev>
References: <28738@nixpkgs.nixlore.dev> <28738.rc136129274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28738#discussion_r136292042
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/weechat-matrix-bridge/library-path.patch b/pkgs/applications/networking/instant-messengers/weechat-matrix-bridge/library-path.patch
> @@ -0,0 +1,13 @@
> [...]
> +@@ -43,6 +43,8 @@ This script maps this as follows:
> + 
> + ]]
> + 
> ++package.cpath = package.cpath .. ";__NIX_LIB_PATH__"
> ++
> + local json = require 'cjson' -- apt-get install lua-cjson
> + local olmstatus, olm = pcall(require, 'olm') -- LuaJIT olm FFI binding ln -s ~/olm/olm.lua /usr/local/share/lua/5.1

fixed

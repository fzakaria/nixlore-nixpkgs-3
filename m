From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Lua/luarocks packaging improvements
Date: Fri, 05 Jul 2019 08:03:56 +0000
Message-ID: <63108.c508670438@nixpkgs.nixlore.dev>
In-Reply-To: <63108@nixpkgs.nixlore.dev>
References: <63108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63108#issuecomment-508670438
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merging this PR broke auto-setting of variables like `$LUA_PATH`.  One regression is #64174.  Another useful property that broke by that is nix-shell usage (lua* won't find the packages).  Example test case:
```
env NIX_PATH=nixpkgs=. nix-shell --pure -p lua luaPackages.http --command 'echo $LUA_PATH'
```
Works on c33153bf^, broken on c33153bf.

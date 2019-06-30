From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.cjson: move to generated
Date: Sun, 30 Jun 2019 20:19:44 +0000
Message-ID: <62714.c507064486@nixpkgs.nixlore.dev>
In-Reply-To: <62714@nixpkgs.nixlore.dev>
References: <62714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62714#issuecomment-507064486
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cjson-2.1.0.6-1 has a bug that prevents it from working with lua >= 5.2:
- https://stackoverflow.com/questions/50281201/symbol-not-found-lua-objlen
- https://github.com/mpx/lua-cjson/issues/56
- https://github.com/openresty/lua-cjson/issues/36

Note that this is a runtime error and is not caught in the process of building the package. (We can add a simple `lua -e "require 'cjson'"` in the `checkPhase` to catch this in the future.)

I haven't found a patch we could apply, so I think we should either 1) mark the package as broken for lua >= 5.2, too, or 2) downgrade the package to 2.1.0-1. (I prefer the downgrade.)

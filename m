From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [RFC] get lua support closer to python
Date: Thu, 15 Mar 2018 15:35:05 +0000
Message-ID: <33903.c373419132@nixpkgs.nixlore.dev>
In-Reply-To: <33903@nixpkgs.nixlore.dev>
References: <33903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33903#issuecomment-373419132
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grwlf I would like to get the nox-review to succeed but it seems like the torch packages fail even on master. `nix-build -A torchPackages.sundown ~/nixpkgs` won't find lua.h but if I replace $out with ${lua} in torch-distro.nix, then packages try to install in the readonly ${lua} folder. and fail (`nix-build -A torchPackages.optim ~/nixpkgs` for instance)
```
            variables = {
              LUA_BINDIR = "$out/bin";
              LUA_INCDIR = "$out/include";
              LUA_LIBDIR = "$out/lib/lua/${lua.majorVersion}";
            };
```
Is there a way to ignore these packages or change the packaging so that it works better ? (even better would be using .rocks files to match my PR but I guess this is too hard a task). Maybe I could try to adapt the code to work with rockspecs as in torchPackages, the src is also available.

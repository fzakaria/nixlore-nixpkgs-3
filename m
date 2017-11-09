From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.2.0 -> 0.2.1
Date: Thu, 09 Nov 2017 01:46:28 +0000
Message-ID: <31409.c343021067@nixpkgs.nixlore.dev>
In-Reply-To: <31409@nixpkgs.nixlore.dev>
References: <31409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31409#issuecomment-343021067
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started some work on pulling the lua test libraries into nixos but that might take some time still. It would be cool if you could add a shellhook to export the embedded lua libraries from .deps/ into LUA_(C)PATH .
Also nvim now guarantee that luajit is available so it should be promoted to a propagatedBuildInput. I don't think there is a need to pass both luajitPackages and luaPackages. We should have only one set, maybe luaPackages and pass callPackage { luaPackages = luajitPackages }.

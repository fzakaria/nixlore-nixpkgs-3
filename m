From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] Add an option to build externally Haskell libraries bundled with GHC
Date: Thu, 27 Nov 2014 09:08:15 +0000
Message-ID: <5134.c64763100@nixpkgs.nixlore.dev>
In-Reply-To: <5134@nixpkgs.nixlore.dev>
References: <5134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5134#issuecomment-64763100
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This allows one to set config.haskell.buildCoreLibraries, which builds updated versions of some libraries bundled with GHC from Hackage. 

This description seems a wee bit misleading, no? The patch doesn't build any updated core libraries, it just disables the `check` phase of many other packages to avoid the `doctest` dependency, which would otherwise refer to the core package `transformers`. That seems like quite a hack!

Besides, wouldn't it be much easier to just instantiate the whole `haskell-packages.nix` set with `enableCheckPhase = false`?

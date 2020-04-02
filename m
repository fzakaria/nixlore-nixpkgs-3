From: "ivan-timokhin" <ivan-timokhin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_13 doesn't build
Date: Thu, 02 Apr 2020 10:24:04 +0000
Message-ID: <82008.c607758421@nixpkgs.nixlore.dev>
In-Reply-To: <82008@nixpkgs.nixlore.dev>
References: <82008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82008#issuecomment-607758421
X-GitHub-Login: ivan-timokhin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried reproducing test failures locally, and, curiously, while I can reproduce them via `nix-build`, I *can't* reproduce them via `nix-shell --pure --command genericBuild`, which I tried per the [advice from the wiki](https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages) (I get additional libgit2-related errors, but those are a known upstream issue with [patch available](https://github.com/JuliaLang/julia/pull/35232)). So whatever is causing these issues appears to be sensitive to where (and by whom) exactly the package is being built.

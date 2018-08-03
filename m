From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update simgrid 3.19.1 -> 3.20 + parallel tests + enable darwin
Date: Fri, 03 Aug 2018 13:17:40 +0000
Message-ID: <42721.c410250101@nixpkgs.nixlore.dev>
In-Reply-To: <42721@nixpkgs.nixlore.dev>
References: <42721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42721#issuecomment-410250101
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I desagree because ``ctest -j 0`` is not understand by cmake so I need to compute the number of cores to get the intended behavior that is documented  in the manual  (https://nixos.org/nix/manual/#sec-common-options) 

> The value 0 means that the builder should use all available CPU cores in the system.

Also, If the ``enableParallelBuilding`` is disable I want it to be disabled for the tests too, which is not the case with the simple one-liner.

By the way, this way of doing things is not coming from me, I get this implementation from here: https://github.com/NixOS/nixpkgs/blob/caccc40ad01c4159a5a627b17d3db12ac67fa252/pkgs/build-support/vm/default.nix#L218-L222

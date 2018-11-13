From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.nixosTests doesn't make sense
Date: Tue, 13 Nov 2018 22:02:51 +0000
Message-ID: <50301.c438455298@nixpkgs.nixlore.dev>
In-Reply-To: <50301@nixpkgs.nixlore.dev>
References: <50301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50301#issuecomment-438455298
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't even know this was a thing, and I think `nix-build nixos/tests/virtualbox.nix --arg enableUnfree true` makes much more sense than passing an already imported package set. This way each test can define what parameters are available and what actually makes sense.

As for ofborg, we could provide builds and tests for unfree software since no caches are redistributed. However there are some ideas on doing that for debugging purposes so for now it's best not to diverge too much from hydra in terms of what we build and how we evaluate IMHO.

From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/make-test: don't pick up impure overlays
Date: Sun, 08 Dec 2019 14:11:20 +0000
Message-ID: <75170.c562952549@nixpkgs.nixlore.dev>
In-Reply-To: <75170@nixpkgs.nixlore.dev>
References: <75170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75170#issuecomment-562952549
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, maybe it's a better idea to just import ../../pkgs/top-level instead, because every time there is a new attribute added to impure.nix we need to change the arguments of all those imports again?

That sounds like a good idea, but I'm not sure what to pass to the one and only mandatory `../../pkgs/top-level/default.nix` argument named `localSystem`. On my x86 system it seems the `localSystem` value passed is `{}`. Is that a reasonable value to "hardcode" into all nixpkgs imports in the various nixos tests? Ping @Ericson2314.

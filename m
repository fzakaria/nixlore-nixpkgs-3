From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: preserve overrideScope on override
Date: Mon, 27 Feb 2017 13:23:44 +0000
Message-ID: <9336.c282718558@nixpkgs.nixlore.dev>
In-Reply-To: <9336@nixpkgs.nixlore.dev>
References: <9336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9336#issuecomment-282718558
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar yes still necessary:

```
d-cube:/c/nixpkgs (master=) nix-build -E 'with (import ./. {}); (haskellPackages.acme-realworld.override {}).overrideScope (self: super: {})'
error: attribute ‘overrideScope’ missing, at (string):1:23
```

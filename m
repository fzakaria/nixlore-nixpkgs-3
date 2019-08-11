From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] LTS Haskell 14.0
Date: Sun, 11 Aug 2019 20:58:19 +0000
Message-ID: <66468.c520259750@nixpkgs.nixlore.dev>
In-Reply-To: <66468@nixpkgs.nixlore.dev>
References: <66468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66468#issuecomment-520259750
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same error when trying to rebuild system
```
...
while evaluating the attribute 'handled' at <nixpkgs>/pkgs/stdenv/generic/check-meta.nix:250:7:
while evaluating 'handleEvalIssue' at <nixpkgs>/pkgs/stdenv/generic/check-meta.nix:146:38, called from <nixpkgs>/pkgs/stdenv/generic/check-meta.nix:251:14:
Package ‘hpack-0.31.2’ in <nixpkgs>/pkgs/development/haskell-modules/hackage-packages.nix:119517 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.
```

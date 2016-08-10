From: "jezen" <jezen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package 'mono-traversable-1.0.0.1' is broken
Date: Wed, 10 Aug 2016 15:27:16 +0000
Message-ID: <17635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17635
X-GitHub-Login: jezen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am unable to build my Haskell project because there is a problem with either 'mono-traversable-1.0.0.1', or 'semigroups-0.18.2', or both.

I do not know whether or not this is related to https://github.com/NixOS/nixpkgs/issues/16542.

This is perhaps an issue for @peti.

When I try building my project from the `nix-shell`, my build fails with [this output](http://sprunge.us/AjfI).
### Steps to reproduce

IRC user ‘obadz’ says:

> `nix-build -E 'with import <nixpkgs> {}; haskell.packages.ghc7103.ghcWithPackages( h: with h; [ mono-traversable ] )'` reproduces

However, the following does succeed:

`nix-build '<nixpkgs>' -A haskell.packages.ghc7103.mono-traversable`

User ‘obadz’ continues with:

> I suspect there are conflicting packages in the hydra cache itself
## Technical details
- System: Ubuntu 12.04 LTS
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre88082.f242b75

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17635

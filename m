From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Semi-automated Emacs package updates
Date: Wed, 15 Nov 2017 02:43:30 +0000
Message-ID: <31334.c344468791@nixpkgs.nixlore.dev>
In-Reply-To: <31334@nixpkgs.nixlore.dev>
References: <31334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31334#issuecomment-344468791
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that's an issue that maybe should be looked at in NixOS/nix.

You can do something like this:
```
nix-build -E 'with import <nixpkgs> {config.allowBroken = true;}; lib.filterAttrs (key: value: (lib.isDerivation value) && !((builtins.hasAttr "broken" value.meta) && value.meta.broken)) emacsPackagesNg'
```
But it's going to be a huge number of packages.

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell Package Chart-diagrams-1.9 Does Not Build
Date: Tue, 30 Oct 2018 16:40:02 +0000
Message-ID: <49406.c434376984@nixpkgs.nixlore.dev>
In-Reply-To: <49406@nixpkgs.nixlore.dev>
References: <49406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49406#issuecomment-434376984
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The long term solution is to get Chart-diagrams back in Stackage: https://github.com/timbod7/haskell-chart/issues/171

For now though, you can get it to work with some manual constraint solving:
```nix
let nixpkgs = import <nixpkgs> {};
    inherit (nixpkgs) haskell;
in (haskell.packages.ghc843
    .extend (haskell.lib.packageSourceOverrides { SVGFonts = "1.6.0.3"; })
).Chart-diagrams
```

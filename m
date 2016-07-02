From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite Recurion when using haskell.lib.buildStackProject
Date: Sat, 02 Jul 2016 10:42:13 +0000
Message-ID: <16371.c230095603@nixpkgs.nixlore.dev>
In-Reply-To: <16371@nixpkgs.nixlore.dev>
References: <16371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16371#issuecomment-230095603
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can work around this by setting a ghc property:
``` nix
with import <nixpkgs> { };

haskell.lib.buildStackProject {
  name = "hello-example";
  ghc = haskell.packages.ghc7103.ghc;
  buildInputs = [ ];
}
```

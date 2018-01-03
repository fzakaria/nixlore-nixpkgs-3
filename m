From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.cabal-helper build failed on current master
Date: Wed, 03 Jan 2018 18:23:19 +0000
Message-ID: <32969.c355086911@nixpkgs.nixlore.dev>
In-Reply-To: <32969@nixpkgs.nixlore.dev>
References: <32969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32969#issuecomment-355086911
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by:
```
commit d5676b04331efa730aa86c6a3c6cc0769b44a1e1
Author: Peter Simons <simons@cryp.to>
Date:   Tue Dec 19 15:54:30 2017 +0100

    switch "haskellPackages" to GHC 8.2.2 for LTS 10.x

:040000 040000 fe2ba67a117cb639b4d7049a889ca8a95acd49f1 8b5cb71bb5b483bccc8aa436b8154a55524e3f13 M   pkgs
```
Found with git bisect.
```
git bisect start master master~1000
git bisect run nix-build . -A haskellPackages.cabal-helper
```

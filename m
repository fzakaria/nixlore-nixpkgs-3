From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Significant number of Haskell packages unnecessarily marked as broken in 19.03
Date: Sat, 13 Apr 2019 17:18:49 +0000
Message-ID: <59409.c482844349@nixpkgs.nixlore.dev>
In-Reply-To: <59409@nixpkgs.nixlore.dev>
References: <59409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59409#issuecomment-482844349
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case of threadscope this may be due to unsolvable version constraints:
```
$ nix run '(with (import <nixpkgs> {}); haskellPackages.callHackage "threadscope" "0.2.11.1" {})'
error: build of '/nix/store/z33jk3ddk150fvlblnfggys56c92w146-threadscope-0.2.11.1.drv' on 'ssh://ben@ben-server.local' failed: builder for '/nix/store/z33jk3ddk150fvlblnfggys56c92w146-threadscope-0.2.11.1.drv' failed with exit code 1
builder for '/nix/store/z33jk3ddk150fvlblnfggys56c92w146-threadscope-0.2.11.1.drv' failed with exit code 1; last 10 log lines:
    configureFinalizedPackage, called at libraries/Cabal/Cabal/Distribution/Simple/Configure.hs:460:12 in Cabal-2.4.0.1:Distribution.Simple.Configure
    configure, called at libraries/Cabal/Cabal/Distribution/Simple.hs:596:20 in Cabal-2.4.0.1:Distribution.Simple
    confHook, called at libraries/Cabal/Cabal/Distribution/Simple/UserHooks.hs:67:5 in Cabal-2.4.0.1:Distribution.Simple.UserHooks
    configureAction, called at libraries/Cabal/Cabal/Distribution/Simple.hs:178:19 in Cabal-2.4.0.1:Distribution.Simple
    defaultMainHelper, called at libraries/Cabal/Cabal/Distribution/Simple.hs:115:27 in Cabal-2.4.0.1:Distribution.Simple
    defaultMain, called at Setup.hs:2:8 in main:Main
  Setup: Encountered missing dependencies:
  gtk >=0.12 && <0.15, template-haskell <2.14

```
However, I don't recall such cases being marked as broken in the past. In any event, `doJailbreak`ing `threadscope` works fine so marking it as broken seems rather harsh.

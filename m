From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: do not override mkDerivation
Date: Fri, 30 Oct 2015 17:58:20 +0000
Message-ID: <10727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10727
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` nix
  haskellPackages = self:
    let
      mkDerivation = pkgs.callPackage ./generic-builder.nix {
```

I think it is very bad style to shadow a basic symbol with your own local definition. It is also highly irritating and confusing.

The Python infrastructure uses `buildPythonPackage`, Ruby `bundlerEnv`,  golang `buildGoPackage`, Lua `buildLuaPackage`, and we should comply.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10727

From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to build nix package with stack for running on other linux?
Date: Fri, 28 Sep 2018 10:05:36 +0000
Message-ID: <47454.c425388387@nixpkgs.nixlore.dev>
In-Reply-To: <47454@nixpkgs.nixlore.dev>
References: <47454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47454#issuecomment-425388387
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/cabal2nix
offical cabal2nix seems a good solution.

but some error happen：
```
[larluo@larluo-nixos:~/my-repo/HelloWorld]$ cat default.nix 
{ mkDerivation, aeson, base, bytestring, stdenv }:
mkDerivation {
  pname = "HelloWorld";
  version = "0.1.0.0";
  src = ./.;
  isLibrary = true;
  isExecutable = true;
  libraryHaskellDepends = [ aeson base bytestring ];
  executableHaskellDepends = [ base ];
  testHaskellDepends = [ base ];
  homepage = "https://github.com/githubuser/HelloWorld#readme";
  license = stdenv.lib.licenses.bsd3;
}


[larluo@larluo-nixos:~/my-repo/HelloWorld]$ nix-build -E "with import <nixos-unstable> {}; callPackage ./default.nix {}"
error: anonymous function at /home/larluo/my-repo/HelloWorld/default.nix:1:1 called without required argument 'mkDerivation', at /nix/store/jxh66xw69rwpmx9bakgq3h2i0wm8rxic-nixos-unstable/nixos-unstable/lib/customisation.nix:69:12
```

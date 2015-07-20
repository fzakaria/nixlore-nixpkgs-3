From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document the fact that ~/.ghc contents may interfere with GHC as installled by Nix
Date: Mon, 20 Jul 2015 12:02:01 +0000
Message-ID: <8888.c122863704@nixpkgs.nixlore.dev>
In-Reply-To: <8888@nixpkgs.nixlore.dev>
References: <8888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8888#issuecomment-122863704
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be a generic issue with the additional libraries that I install (nothing seems to work).

For example, I've added 'network' to the GHC env:
```
{ nixpkgs ? import <nixpkgs> {}, compiler ? "ghc7101" }:
let
  inherit (nixpkgs) pkgs;
  ghc = pkgs.haskell.packages.${compiler}.ghcWithPackages (ps: with ps; [
          regex-posix mtl  # mtl is a dependency of regex-posix?
          network
        ]);
in
pkgs.stdenv.mkDerivation {
  name = "my-haskell-env-0";
  buildInputs = [ ghc ];
  shellHook = "eval $(egrep ^export ${ghc}/bin/ghc)";
}
```
But when I try to load it, it fails:
```
[nix-shell:~/haskell-stuff]$ ghci
GHCi, version 7.10.1: http://www.haskell.org/ghc/  :? for help
Prelude> :m +Network

<no location info>:
    Could not find module ‘Network’
    Perhaps you haven't installed the "dyn" libraries for package ‘network-2.6.2.1@netwo_EyO8YcszhNgAxwqfRy3X8M’?
    Use -v to see a list of the files searched for.
Prelude> 
```
The weird part is that the modules seem to be partially installed, because I can auto-complete their name in ghci:
```
Prelude> :m +Network
Network                         Network.HTTP.Types              Network.HTTP.Types.QueryLike    Network.HTTP.Types.Version      Network.Socket.ByteString       Network.Wai
Network.BSD                     Network.HTTP.Types.Header       Network.HTTP.Types.Status       Network.Sendfile                Network.Socket.ByteString.Lazy  Network.Wai.Internal
Network.HTTP.Date               Network.HTTP.Types.Method       Network.HTTP.Types.URI          Network.Socket                  Network.Socket.Internal
```

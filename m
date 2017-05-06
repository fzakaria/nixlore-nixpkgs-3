From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Question: how to deal with haskell packages that have deps behind a flag not reflected in nixpkgs?
Date: Sat, 06 May 2017 19:21:57 +0000
Message-ID: <25564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25564
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to build a simple haskell project compiled with ghcjs which has a dependency on react-flux package. That package when being compiled with ghcjs adds a conditional dependency on ghcjs-base [as seen here](https://hackage.haskell.org/package/react-flux-1.2.3/src/react-flux.cabal). This doesn't appear to be reflected in react-flux package in nixpkgs and I don't know how to conditionally override it to depend on ghcjs-base.

### Steps to reproduce

1. Create simple haskell project.
2. Make it depend or react-flux.
3. Try to build it with ghcjs.

## Technical details

Built on top of a162c6c828 with few custom commits not related to haskell.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25564

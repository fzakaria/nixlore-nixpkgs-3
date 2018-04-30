From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: geant4 derivations cannot be built in a sandbox
Date: Mon, 30 Apr 2018 22:46:04 +0000
Message-ID: <39766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39766
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The derivations under `geant4` (at present only `geant4.v10_0_2` is available, but [v10.4.1 has been PR'd](https://github.com/NixOS/nixpkgs/pull/39514)) cannot be build in a sandbox because external datasets are downloaded during the build stage; building fails when trying to resolve `geant4.cern.ch`. These datasets should probably be downloaded via `fetchurl` instead, prior to building.

### Steps to reproduce
```
$ nix repl
nix-repl> :l <nixpkgs>
nix-repl> :b geant4.v10_0_2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39766

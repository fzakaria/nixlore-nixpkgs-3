From: "drever" <drever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `haskellPackages.http-streams` is marked as broken although it builds
Date: Tue, 04 Feb 2020 14:32:04 +0000
Message-ID: <79227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79227
X-GitHub-Login: drever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running 

```
nix-build --no-out-link -A haskellPackages.http-streams 
```
Results in 

```
Package ‘http-streams-0.8.7.1’ in ~/workspace/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:132580 is marked as broken, refusing to evaluate.
```

Following [this](https://www.youtube.com/watch?v=KLhkAEk8I20) video I ran

```
nix-build --no-out-link -A haskellPackages.http-streams --arg config '{ allowBroken = true; }'
```
and it compiles properly. Why is the package marked as broken?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79227

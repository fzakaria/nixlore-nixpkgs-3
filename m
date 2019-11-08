From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd: Allow unit options to have multiple equal defs
Date: Fri, 08 Nov 2019 07:53:07 +0000
Message-ID: <73024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73024
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

E.g. this allows
```nix
  systemd.services.<name?>.serviceConfig.DynamicUser =
    mkMerge [ true true ];
```
Ping @srhb

Related is https://github.com/NixOS/nixpkgs/pull/65380

###### Things done

- [x] Made sure this actually works by instantiating a NixOS system with above config

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73024
base-commit: f2503c14e534c2d6f9d4df224bbc70ad850ea3c0

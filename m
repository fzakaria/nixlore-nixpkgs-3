From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellng-mysql: fix build
Date: Mon, 02 Feb 2015 22:48:36 +0000
Message-ID: <6111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6111
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed somewhere in `cabal2nix` instead, but I don't know how exactly. Maybe

```
buildTools = Set.insert "mysqlConfig" buildTools
```

just should be replaced with

```
buildTools = Set.insert "mysql" buildTools
```

or something like that at https://github.com/NixOS/cabal2nix/blob/ed71c5aecbc767c1740e1b908e1317e45a362bd9/src/Cabal2Nix/PostProcess.hs#L81 

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6111
base-commit: b9cc04329b19119ae0b2a410868d014f3f82cf10

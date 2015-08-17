From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python: add .env for convenient nix-shell's
Date: Mon, 17 Aug 2015 16:54:34 +0000
Message-ID: <9298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9298
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Idea shamelessly stolen from @peti's wonderful Haskell NG. Use it like this:
```
with import <nixpkgs> {};

(python3.buildEnv.override {
  extraLibs = with python3Packages;
    [ numpy
      requests
    ];
}).env
```
to have all needed libraries in Python's path.

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9298
base-commit: 1a22ad6b1805d5b90dbe632aae6d91692464db6b

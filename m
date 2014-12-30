From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: Fix matchAttrs by importing builtins.length
Date: Tue, 30 Dec 2014 23:27:49 +0000
Message-ID: <5516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5516
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before:
```
nix-repl> :l <nixpkgs>
nix-repl> lib.matchAttrs { foo = "bar"; } { bar = "bas"; }
error: undefined variable ‘length’ at "/home/benley/nix/nixpkgs/lib/attrsets.nix":317:10
```
After:
```
nix-repl> :l <nixpkgs>
nix-repl> lib.matchAttrs { foo = "bar"; } { bar = "bas"; }
false
```
[https://reviewable.io/review_button.png](https://reviewable.io/reviews/nixos/nixpkgs/5516)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5516
base-commit: d137ff33e240db93a95aeff8376e1ea8efabbf2a

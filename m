From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot override zlib with .extend overlay
Date: Sat, 18 May 2019 17:14:12 +0000
Message-ID: <61682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61682
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current nixpkgs `master`, this should break (because I set `zlib = 1`) but has no effect:
```
nix-build --no-link -E '((import <nixpkgs> {}).extend (final: previous: { zlib = 1; })).zlib'
```
In contrast, this breaks as expected:
```
nix-build --no-link -E '((import <nixpkgs> {}).extend (final: previous: { git = 1; })).git'
```
Why does overriding `zlib` specifically have no effect?

I found this problem because my override for `zlib` does absolutely nothing.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61682

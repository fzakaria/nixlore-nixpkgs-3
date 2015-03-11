From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Openssl should not have runtime dependency on perl
Date: Wed, 11 Mar 2015 18:18:25 +0000
Message-ID: <6763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6763
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to this commit, openssl should not have runtime dependency on perl

https://github.com/NixOS/nixpkgs/commit/3f05ed581fb203987fb31733422e0490cedef5ec#diff-d6435511b194efc1d3b6e3276b7f4bdfR39

Yet, when I build
```
with import <nixpkgs> {};

buildEnv {
  name = "openssl";
  paths = [ openssl ];
}
```
It results the following graph with `nix-store -q result --graph | dot -Tpng`

![openssl nix](https://cloud.githubusercontent.com/assets/160447/6603548/83bd4054-c82b-11e4-9b74-15a75d9bab66.png)

That causes the closure for openssl to be pretty much bigger than necessary.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6763

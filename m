From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [wip] aliases: add old aliases for previous Nixpkgs version
Date: Fri, 15 Jun 2018 03:12:32 +0000
Message-ID: <42061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42061
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is adapted from my post:  https://matthewbauer.us/blog/channel-changing.html.

I am still undecided whether this is a good idea but I definitely
think it’s cool. This adds some top-level attributes for old releases
of NixOS/Nixpkgs. With them you can combine old versions of stuff in
one package, fairly easily:

```
{ pkgs }:
pkgs.impala.stdenv.mkDerivation {
  name = "hello";
  src = pkgs.impala.fetchurl { ... };
  buildInput = [ pkgs.gorilla.firefox
                 pkgs.emu.libedit ];
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42061
base-commit: 63d364483cf477a9e8be430be455c9db8d6d71e2

From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin stdenv is broken
Date: Sun, 14 Apr 2019 08:22:36 +0000
Message-ID: <59450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59450
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
building '/nix/store/b3vyrfzarzyh51n7fj9wrpw12sq3765l-stdenv-darwin.drv'...
output '/nix/store/3agkxvkbhfpimnx5imr09q4rq9pxmjda-stdenv-darwin' is not allowed to refer to the following paths:
  /nix/store/jnzhx3hni0ds1wf49z8wfnxi3qdnkk6q-gnum4-1.4.18
  /nix/store/smdncnz5pkl5q39k4ldk8bh84p2hmj19-bison-3.3.2
```

### Steps to reproduce

1. Use darwin
2. Try to build anything from master.

Bisecting showed that the offending commit is 1279016787f72d004c09b1fb562a0f6946bfdc4b

cc @ctheune @andir @vcunat @FRidh @NixOS/darwin-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59450

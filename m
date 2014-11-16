From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: while querying the derivation named `distcc-links-wrapper':
Date: Sun, 16 Nov 2014 12:26:48 +0000
Message-ID: <5002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5002
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's currently an evaluation error which is breaking all the travis builds:

```
$ `nix-env -qa --show-trace -P --out-path -f .`

error: while querying the derivation named `distcc-links-wrapper':
while evaluating the attribute `gcc' of the derivation `distcc-links-wrapper' at /home/me/nixpkgs/pkgs/build-support/gcc-wrapper/default.nix:30:3:
while evaluating the attribute `langCC' of the derivation `distcc-links' at /home/me/nixpkgs/pkgs/build-support/trivial-builders.nix:10:14:
attribute `langCC' missing, at /home/me/nixpkgs/pkgs/development/tools/misc/distcc/default.nix:45:12
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5002

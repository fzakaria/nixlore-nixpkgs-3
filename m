From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mkDerivation: Fix errors from #27365
Date: Sat, 15 Jul 2017 17:58:25 +0000
Message-ID: <27407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27407
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`configureFlags = null` lead to a type error, and one overrideDrv needed to be converted to to append a configureFlags list instead of string due to the normalization.

Thanks @vcunat for alerting me to the issues---sorry I did not catch them before merging my own PR.


###### Things done

`nix-build pkgs/top-level/release.nix -A tarball` now succeeds.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27407
base-commit: b3729eb3f228dbaa76477a84c0bbe861cb8aa3d7

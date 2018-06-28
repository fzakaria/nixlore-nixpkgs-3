From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.cheroot is broken due to missing dependencies in unstable
Date: Thu, 28 Jun 2018 07:29:21 +0000
Message-ID: <42715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42715
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
cheroot 6.3.2 depends on backports_functools_lru_cache and pytest-testmon to run its tests.


### Steps to reproduce
Try to build cheroot 6.3.2 from nixpkgs-unstable (updated in https://github.com/NixOS/nixpkgs/commit/095a58c09b1cda941358e5fd4c62682a8c0376bf)


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

- system: `"x86_64-linux"`
 - host os: `Linux 4.14.51, NixOS, 18.03.132768.94d80eb7247 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `""`
 - nixpkgs: `/nix/store/gsqxmqmpbq40d62z0fnbyih00lgzx0ac-nixexprs.tar.xz`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42715

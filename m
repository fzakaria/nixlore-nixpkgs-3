From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-github: broken on unstable for darwin
Date: Sun, 25 Nov 2018 09:26:44 +0000
Message-ID: <51017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51017
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
builder for '/nix/store/5hhcjz4aaijpm545njjc97i35g20zhv1-python3.7-effect-0.11.0.drv' failed with exit code 2; last 10 log lines:
  E                 ^
  E   SyntaxError: invalid syntax
  =============================== warnings summary ===============================
  /nix/store/f2a1pyrsxfcfsl9s5bg4my7xf83r1f94-python3.7-unittest2-1.1.0/lib/python3.7/site-packages/unittest2/compatibility.py:143
    /nix/store/f2a1pyrsxfcfsl9s5bg4my7xf83r1f94-python3.7-unittest2-1.1.0/lib/python3.7/site-packages/unittest2/compatibility.py:143: DeprecationWarning: Using or importing the ABCs from 'collections' instead of from 'collections.abc' is deprecated, and in 3.8 it will stop working
      class ChainMap(collections.MutableMapping):

  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  !!!!!!!!!!!!!!!!!!! Interrupted: 2 errors during collection !!!!!!!!!!!!!!!!!!!!
  ===================== 1 warnings, 2 error in 2.02 seconds ======================
cannot build derivation '/nix/store/7g68q2hp566xcs1bnx9d7ikgjabvx0cj-nix-prefetch-github-1.3.drv': 1 dependencies couldn't be built
```
cc @seppeljordan


### Steps to reproduce



## Technical details
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.0.0, macOS 10.14`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixpkgs-18.09pre149107.3878342ef02"`
 - nixpkgs: `/Users/username/path/to/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51017

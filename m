From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hslua broken on i686
Date: Wed, 25 Apr 2018 07:20:40 +0000
Message-ID: <39470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39470
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
compilation of haskellPackages.hslua fails with one failed test and breaks git-annex and pandoc which depend on that

### Steps to reproduce
```
[woffs@lapdoepp:~/git/nixpkgs] (master=) $ nix-build -A haskellPackages.hslua
[...]
    C functions
      Registering a C function and calling it from Lua:           FAIL
        test/Foreign/LuaTest.hs:162:
        greeting function failed
        expected: Right ["Caffeine","induced","nonsense"]
         but got: Right []
[...]
1 out of 113 tests failed (1.83s)
Test suite test-hslua: FAIL
```

## Technical details
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"i686-linux"`
 - host os: `Linux 4.14.35, NixOS, 18.03.132083.06c576b0525 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(woffs): `""`
 - channels(root): `"nixos-18.03.132083.06c576b0525, nixos1709-17.09.3238.e984f9e48e1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39470

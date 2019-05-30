From: "petersjt014" <petersjt014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Git currently does not build on i686
Date: Thu, 30 May 2019 22:46:55 +0000
Message-ID: <62268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62268
X-GitHub-Login: petersjt014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Right now Git is not building on i686. This is also blocking any derivations that depend on it.

### Steps to reproduce

Run `nixos-rebuild build --upgrade` on a baremetal i686 machine. I suspect that adding something along the lines of `--argstr system i686-linux` might accomplish the same on x86-64 (I think that's how that flag works)--if not, using a qemu vm almost certainly would.

## Technical details

The full build log is [here](http://0x0.st/zBP7.txt), but the main issue appears to be test failure(s) near the very end:

```
...
t9832-unshelve.sh .................................. skipped: skipping git p4 tests; no p4 or p4d
t9833-errors.sh .................................... skipped: skipping git p4 tests; no p4 or p4d
t9901-git-web--browse.sh ........................... ok
/build/git-2.19.2/t/../contrib/completion/git-completion.bash: line 377: compgen: command not found
t9902-completion.sh ................................ ok
t9903-bash-prompt.sh ............................... ok

Test Summary Report
-------------------
t4202-log.sh                                     (Wstat: 256 Tests: 84 Failed: 3)
  Failed tests:  26-27, 30
  Non-zero exit status: 1
t7810-grep.sh                                    (Wstat: 256 Tests: 221 Failed: 5)
  Failed tests:  37, 81, 182-183, 201
  Non-zero exit status: 1
Files=832, Tests=19441, 3627 wallclock secs (16.09 usr  3.24 sys + 1190.40 cusr 2055.47 csys = 3265.20 CPU)
Result: FAIL
make[1]: *** [Makefile:52: prove] Error 1
make[1]: Leaving directory '/build/git-2.19.2/t'
make: *** [Makefile:2642: test] Error 2
builder for '/nix/store/j6m2p15kppcjng80i565nwhb6f8hhidx-git-2.19.2.drv' failed with exit code 2
cannot build derivation '/nix/store/sjjjh89knhw2p9y0abx9fg7d975x2l53-gpgme-1.12.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p6nh6z7znkcksq9fz96k90xyapadxi96-rustc-1.32.0.drv': 1 dependencies couldn't be built
...
```

It looks like the lack of `compgen` might be the only issue, but since the tests immediately before and after the error pass I don't know for sure.

`nix-info`:

```
 - system: `"i686-linux"`
 - host os: `Linux 4.19.44, NixOS, 19.03.172657.cdec6217d98 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172764.50d5d73e22b, nixos-unstable-19.09pre181008.eccb90a2d99"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62268

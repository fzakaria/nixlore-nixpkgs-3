From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gtksourceview build broken on staging
Date: Tue, 29 Jan 2019 18:25:48 +0000
Message-ID: <54894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54894
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
...
PASS: test-language
../test-driver: line 107: 25669 Aborted                 "$@" > $log_file 2>&1
FAIL: test-languagemanager
PASS: test-mark
PASS: test-printcompositor
PASS: test-regex
PASS: test-region
PASS: test-search-context
PASS: test-space-drawer
PASS: test-stylescheme
PASS: test-styleschememanager
PASS: test-undo-manager
PASS: test-utils
PASS: test-view
============================================================================
Testsuite summary for gtksourceview 3.24.9
============================================================================
# TOTAL: 22
# PASS:  21
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See testsuite/test-suite.log
Please report to http://bugzilla.gnome.org/enter_bug.cgi?product=gtksourceview
============================================================================
make[3]: *** [Makefile:1230: test-suite.log] Error 1
make[3]: Leaving directory '/build/gtksourceview-3.24.9/testsuite'
make[2]: *** [Makefile:1338: check-TESTS] Error 2
make[2]: Leaving directory '/build/gtksourceview-3.24.9/testsuite'
make[1]: *** [Makefile:1555: check-am] Error 2
make[1]: Leaving directory '/build/gtksourceview-3.24.9/testsuite'
make: *** [Makefile:654: check-recursive] Error 1
builder for '/nix/store/3xhspd0ifpbyq2jjfpic89jgcxmcyl8r-gtksourceview-3.24.9.drv' failed with exit code 2
cannot build derivation '/nix/store/qbzr8kd22pibipsk1vilk9ymx730nvgd-elementary-code-3.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2y7nib2nm94plv0krx8gqgh71a2hjzaf-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kzl9738ignwbyc06lja2j9031b2ag7qb-nixos-system-imac-19.03.git.bd62ac6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kzl9738ignwbyc06lja2j9031b2ag7qb-nixos-system-imac-19.03.git.bd62ac6.drv' failed
```

### Steps to reproduce

rebuild from staging branch (bd62ac6b88c6690294a6c257f9fe5dd8bcbb2b00)

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.16, NixOS, 19.03.git.8291376 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-18.09.1829.0396345b794, nixos-hardware, nixos-unstable-19.03pre164715.201d739b0ff"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54894

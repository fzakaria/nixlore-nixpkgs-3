From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualboxGuestAdditions: Add missing library paths to patchelf.
Date: Sun, 06 Dec 2015 18:41:19 +0000
Message-ID: <11509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11509
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If one tries to use the virtualbox DRI driver from non-NixOS (via setting of LIBGL_DRIVERS_PATH), missing rpaths in libOGL.so cause a weird application crash:

```
Inconsistency detected by ld.so: dl-open.c: 680: _dl_open: Assertion `_dl_debug_initialize (0, args.nsid)->r_state == RT_CONSISTENT' failed!
```

This seems like a secondary issue because libXcomposite.so os not found; setting LD_PRELOAD or LD_LIBRARY_PATH appropriately solves it. I have not verified that this particular fix works (only that it builds), but it should.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11509
base-commit: 3441848ca695cacaebb51dd0ccb414e00cf06de9

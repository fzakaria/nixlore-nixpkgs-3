From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] darwin: cryptography: add needed inputs and fix darwin builtools check
Date: Sun, 25 Oct 2015 07:32:37 +0000
Message-ID: <10594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10594
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may not pass on 10.11 without updating impure deps for frameworks.

@pikajude I had to add the following impure-desp to make this build for pythonPackages.cryptography pass on 10.11 (otherwise it failed during tests):

```
    "/usr/lib/libOpenScriptingUtil.dylib"
    "/usr/lib/libenergytrace.dylib"
```

Not sure, into which framework those belong to.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10594
base-commit: 84903a4846a6bac7ae1264d105bcd1658b24b148

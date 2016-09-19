From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get rid of composableDerivation
Date: Mon, 19 Sep 2016 15:29:40 +0000
Message-ID: <18763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18763
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few packages use `composableDerivation`, which is complicated to understand. Since all other thousand packages use `.override` mechanism, we should convert the rest of dozen to do the same.

This is part of the effort to standardize the codebase.

Refs https://github.com/NixOS/nixpkgs/issues/18762

Scope:

```
$ git grep composableDerivation| wc -l
38
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18763

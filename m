From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresql service: remove redundant services.postgresql.package option
Date: Sat, 30 Apr 2016 06:47:04 +0000
Message-ID: <15098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15098
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- Built on platform(s)
  - [x] NixOS
- [x] Tested execution of service
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is no longer needed now that `system.stateVersion` is available.

If a customized version of postgresql is needed, then it can be
specified with the usual packageOverrides mechanism:

```
  nixpkgs.config.packageOverrides = super: {
    postgresqlXX = super.postgresqlXX.override { ... };
  };
```

where XX is the postgresql version corresponding to the value of
`system.stateVersion` in use.

Similarly, old versions of postgresql can be specified with `postgresqlXX = super.postgresqlYY`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15098
base-commit: 7a37ac15b3fdca4dfa5c16fcc2a4de1294f5dc87

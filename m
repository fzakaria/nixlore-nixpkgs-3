From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opendkim and libmilter: hardening with Canary, PIE, Full RELRO and FORTIFY_SOURCE
Date: Mon, 06 Apr 2015 15:22:39 +0000
Message-ID: <7211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7211
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# checksec --proc opendkim
        COMMAND    PID RELRO             STACK CANARY           NX/PaX        PIE
        opendkim   9635 Full RELRO        Canary found           NX enabled    PIE enabled             
        opendkim   9636 Full RELRO        Canary found           NX enabled    PIE enabled             

# lsof -Pn -p 9635 |grep -i milter
opendkim 9635 opendkim  mem    REG                8,2    74198 1350935 /nix/store/hash-libmilter-8.14.8/lib/libmilter.so.

# checksec --file /nix/store/hash-libmilter-8.14.8/lib/libmilter.so.
RELRO           STACK CANARY      NX            PIE             RPATH      RUNPATH      FILE
Full RELRO      Canary found      NX enabled    DSO             RPATH      RUNPATH      /nix/store/hash-libmilter-8.14.8/lib/libmilter.so.

```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7211
base-commit: 9395a4c645530d17e21b76f46384954d2417a668

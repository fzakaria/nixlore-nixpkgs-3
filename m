From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dhcpcd: hardening with Canary, PIE, Full RELRO and FORTIFY_SOURCE
Date: Mon, 06 Apr 2015 15:31:32 +0000
Message-ID: <7213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7213
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# checksec --proc dhcpcd
         COMMAND    PID RELRO             STACK CANARY           NX/PaX        PIE
          dhcpcd    479 Full RELRO        Canary found           NX enabled    PIE enabled             

# checksec --file /nix/store/hash-dhcpcd-6.5.1/lib/dhcpcd/dev/udev.so
RELRO           STACK CANARY      NX            PIE             RPATH      RUNPATH      FILE
Full RELRO      Canary found      NX enabled    DSO             RPATH      RUNPATH      /nix/store/hash-dhcpcd-6.5.1/lib/dhcpcd/dev/udev.so

```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7213
base-commit: 9395a4c645530d17e21b76f46384954d2417a668

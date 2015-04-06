From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cron: hardening with Canary, PIE, Full RELRO and FORTIFY_SOURCE
Date: Mon, 06 Apr 2015 15:17:51 +0000
Message-ID: <7210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7210
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to explicitly specify `-g -I.` at the CFLAGS here, otherwise  it is lost.

```
# checksec --proc cron
         COMMAND    PID RELRO             STACK CANARY           NX/PaX        PIE
            cron   6261 Full RELRO        Canary found           NX enabled    PIE enabled  
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7210
base-commit: 9395a4c645530d17e21b76f46384954d2417a668

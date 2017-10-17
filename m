From: "corpix" <corpix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Udiskie fails to mount devices after upgrade
Date: Tue, 17 Oct 2017 12:18:14 +0000
Message-ID: <30506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30506
X-GitHub-Login: corpix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have upgraded udiskie to 1.7.1 on my system and now it fails to unlock the LUKS encrypted drives with error:
```
udiskie-start[1912]: failed to unlock /org/freedesktop/UDisks2/block_devices/sdc1: __call__() takes exactly 2 arguments (3 given)
```

I have a nixpkgs repository checked out, reverted #30363, now it works fine.

### Steps to reproduce

1. Install 1.7.1 version
2. Plug in LUKS encrypted flash drive
3. See a previously mentioned error in systemd journal

## Technical details

* System: 18.03.git.f6c10ad2e6 (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 18.03.git.f6c10ad2e6
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30506

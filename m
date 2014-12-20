From: "paraseba" <paraseba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Bumblebee config to enable multiple monitors
Date: Sat, 20 Dec 2014 11:13:45 +0000
Message-ID: <5410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5410
X-GitHub-Login: paraseba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added configurations to `bumblebee` package to easy multiple monitors on Optimus
machines. By default bumblebee doesn't use EDID, which makes things harder.

The behaviour of the default `bumblebee` package hasn't change, so this change
is backwards compatible. Users who want to connect a monitor to their discrete
card should use the package `bumblebee_monitor` instead.

Also added new configuration option to nixos bumblebee module:

```
hardware.bumblebee.connectMonitor = true
```

will enable the new configuration, but the default is still false.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5410
base-commit: c2af4f3ea8cbeaf30b67e9391c318fce5b555079

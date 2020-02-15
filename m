From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos-containers: fix atomic restart
Date: Sat, 15 Feb 2020 08:51:25 +0000
Message-ID: <80169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80169
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos containers: remove --keep-unit (revert 810680bcae1f8ca23744544e87fbf03b705e9493)
    
Fixes https://github.com/NixOS/nixpkgs/issues/43652
Fixes https://github.com/NixOS/nixpkgs/issues/16753
Alternative fix for https://github.com/NixOS/nixpkgs/pull/39717
The fix in https://github.com/NixOS/nixpkgs/pull/76719 was not enough
    
    `--keep-unit` ties systemd-nspawn container to systemd unit. When
    unit is restarted (ie atomic operation "restart", not two separate
    "stop" and "start") systemd assumes that unit didn't disappear.
    Hence machine didn't disappear. Though it may as well be systemd bug
    that machine is left in `closing` state forever.
    
    If unit is stopped (or stopped due to failure), associated machine is also stopped,
    so service can start fresh.
    
    When --keep-unit is removed, resource slice isn't changed though - it is machine.slice by default for
    nspawn containers.

cc @erikarvstedt @peterhoeg @flokli @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80169
base-commit: 6f24be13ee1e28fb48dbd8cdc59edbf51633cbec

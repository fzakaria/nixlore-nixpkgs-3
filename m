From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tor service does not start
Date: Sat, 28 Apr 2018 07:56:18 +0000
Message-ID: <39640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39640
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After a `nixos-rebuild` run, `tor.service` ceased to start.

### Steps to reproduce

I have `tor` in `environment.systemPackages` as well as `services.tor.enable = true;`. I'm on latest `nixos-unstable`. Not sure if this is enough to reproduce.

And here is what `journalctl -xe` has to say:

```
Apr 28 14:47:27 nixos systemd[1]: Starting Tor Daemon...
-- Subject: Unit tor.service has begun start-up
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- Unit tor.service has begun starting up.
Apr 28 14:47:27 nixos systemd[4366]: tor.service: Failed to set up mount namespacing: No such file or directory
Apr 28 14:47:27 nixos systemd[4366]: tor.service: Failed at step NAMESPACE spawning /nix/store/s5ipgml9pvh697k18nm9941fbij3d7kg-unit-script/bin/tor-pre-start: No such file or directory
-- Subject: Process /nix/store/s5ipgml9pvh697k18nm9941fbij3d7kg-unit-script/bin/tor-pre-start could not be executed
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- The process /nix/store/s5ipgml9pvh697k18nm9941fbij3d7kg-unit-script/bin/tor-pre-start could not be executed and failed.
-- 
-- The error number returned by this process is 2.
```

## Technical details

system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.0, channels(root): "nixos-18.09pre135256.6c064e6b1f3", channels(mark): "", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39640

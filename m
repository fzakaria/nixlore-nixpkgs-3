From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-timesyncd.service fails during 19.03 -> 19.09 upgrade
Date: Sun, 22 Sep 2019 18:55:26 +0000
Message-ID: <69258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69258
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(This is with b20a0e49c8c0d5c84b917bfbbe3f2ead31886a67 applied.)

```
# nixos-rebuild test --flake ~eelco/Misc/eelco-configurations/hagbard
...
Job for systemd-timesyncd.service failed because the control process exited with error code.
...
warning: the following units failed: systemd-timesyncd.service

● systemd-timesyncd.service - Network Time Synchronization
   Loaded: loaded (/nix/store/ag67dibj50z39rw1sr39zjd0dx6zcf2d-systemd-243/example/systemd/system/systemd-timesyncd.service; enabled; vendor preset: enabled)
  Drop-In: /nix/store/dyvdcmxf58ch46iypm7x5w8jh999anr2-system-units/systemd-timesyncd.service.d
           └─overrides.conf
   Active: failed (Result: exit-code) since Sun 2019-09-22 20:48:30 CEST; 1s ago
     Docs: man:systemd-timesyncd.service(8)
  Process: 15892 ExecStart=/nix/store/ag67dibj50z39rw1sr39zjd0dx6zcf2d-systemd-243/lib/systemd/systemd-timesyncd (code=exited, status=238/STATE_DIRECTORY)
 Main PID: 15892 (code=exited, status=238/STATE_DIRECTORY)
       IP: 0B in, 0B out
      CPU: 541us

Sep 22 20:48:30 hagbard systemd[1]: systemd-timesyncd.service: Service has no hold-off time (RestartSec=0), scheduling restart.
Sep 22 20:48:30 hagbard systemd[1]: systemd-timesyncd.service: Scheduled restart job, restart counter is at 5.
Sep 22 20:48:30 hagbard systemd[1]: Stopped Network Time Synchronization.
Sep 22 20:48:30 hagbard systemd[1]: systemd-timesyncd.service: Start request repeated too quickly.
Sep 22 20:48:30 hagbard systemd[1]: systemd-timesyncd.service: Failed with result 'exit-code'.
Sep 22 20:48:30 hagbard systemd[1]: Failed to start Network Time Synchronization.
warning: error(s) occurred while switching to the new configuration
```

The journal also contains:
```
Sep 22 20:48:30 hagbard systemd[15869]: systemd-timesyncd.service: Failed to set up special execution directory in /var/lib: Not a directory
Sep 22 20:48:30 hagbard systemd[15869]: systemd-timesyncd.service: Failed at step STATE_DIRECTORY spawning /nix/store/ag67dibj50z39rw1sr39zjd0dx6zcf2d-systemd-243/lib/systemd/systemd-timesyncd: Not a directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69258

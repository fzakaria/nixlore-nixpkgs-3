From: "mzabani" <mzabani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: display-manager.service fails to start #2
Date: Sat, 30 Nov 2019 14:04:35 +0000
Message-ID: <74736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74736
X-GitHub-Login: mzabani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After booting, the display manager doesn't come up with NixOS 19.09. There's another posted issue with the same symptom but which seems to be a different problem: https://github.com/NixOS/nixpkgs/issues/62383

**To Reproduce**
1. Use the following configuration.nix: https://gist.github.com/mzabani/ce02eda44f1812097975c2af4384c8f0
2. Use the following nix channel and run `nixos-rebuild switch --upgrade` from a 18.09 NixOS system.
```
# nix-instantiate --eval -E '(import <nixpkgs> {}).lib.version'
"19.09.1320.4ad6f1404a8"
```
3. Boot into the new system, run `systemctl status display-manager.service`:
```
● display-manager.service - X11 Server
   Loaded: loaded (/nix/store/sw9hdni0zvasc49hin91g91araydmc7p-unit-display-manager.service/display-manager.service; linked; vendor preset: enabled)
   Active: failed (Result: exit-code) since Sat 2019-11-30 10:44:50 -03; 49s ago
  Process: 904 ExecStartPre=/nix/store/whfc2qz651zbvzdph51qjqajkncqg471-unit-script-display-manager-pre-start (code=exited, status=0/SUCCESS)
  Process: 906 ExecStart=/nix/store/qj14p4v0xi21zlsbcndxpp64dwyjddp0-unit-script-display-manager-start (code=exited, status=1/FAILURE)
 Main PID: 906 (code=exited, status=1/FAILURE)
       IP: 0B in, 0B out
      CPU: 56ms

Nov 30 10:44:50 nixos systemd[1]: display-manager.service: Service RestartSec=200ms expired, scheduling restart.
Nov 30 10:44:50 nixos systemd[1]: display-manager.service: Scheduled restart job, restart counter is at 3.
Nov 30 10:44:50 nixos systemd[1]: Stopped X11 Server.
Nov 30 10:44:50 nixos systemd[1]: display-manager.service: Start request repeated too quickly.
Nov 30 10:44:50 nixos systemd[1]: display-manager.service: Failed with result 'exit-code'.
Nov 30 10:44:50 nixos systemd[1]: Failed to start X11 Server.
```
**Expected behavior**
The display manager should start after booting without issues.

**Metadata**
```
# nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.84, NixOS, 19.09.1320.4ad6f1404a8 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(mzabani): `"nixos-18.09.2574.a7e559a5504, nixpkgs-19.09pre183693.baa75f0c25a"`
 - channels(root): `"nixos-19.09.1320.4ad6f1404a8, nixpkgs-20.03pre202154.58fb23f72ad"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74736

From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failed to start Network Time Synchronization.
Date: Sat, 11 Nov 2017 21:35:59 +0000
Message-ID: <31540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31540
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
root@nixos_laptop> nixos-rebuild switch
building Nix...
building the system configuration...
activating the configuration...
setting up /etc...
setting up tmpfiles
the following new units were started: sys-devices-virtual-net-wg0.device, sys-subsystem-net-devices-wg0.device, wireguard.service
warning: the following units failed: systemd-timesyncd.service

● systemd-timesyncd.service - Network Time Synchronization
   Loaded: loaded (/nix/store/4rv8z4s8hvs11r98414gqzkvxws5kii5-systemd-234/example/systemd/system/systemd-timesyncd.service; enabled; vendor preset: enabled)
  Drop-In: /nix/store/yr7yppbvy8ibpjzdb4f0ra10063avjpx-system-units/systemd-timesyncd.service.d
           └─overrides.conf
   Active: failed (Result: exit-code) since Sat 2017-11-11 20:19:13 UTC; 4s ago
     Docs: man:systemd-timesyncd.service(8)
  Process: 16674 ExecStart=/nix/store/4rv8z4s8hvs11r98414gqzkvxws5kii5-systemd-234/lib/systemd/systemd-timesyncd (code=exited, status=226/NAMESPACE)
 Main PID: 16674 (code=exited, status=226/NAMESPACE)

Nov 11 20:19:13 nixos_laptop systemd[1]: systemd-timesyncd.service: Unit entered failed state.
Nov 11 20:19:13 nixos_laptop systemd[1]: systemd-timesyncd.service: Failed with result 'exit-code'.
Nov 11 20:19:13 nixos_laptop systemd[1]: systemd-timesyncd.service: Service has no hold-off time, scheduling restart.
Nov 11 20:19:13 nixos_laptop systemd[1]: Stopped Network Time Synchronization.
Nov 11 20:19:13 nixos_laptop systemd[1]: systemd-timesyncd.service: Start request repeated too quickly.
Nov 11 20:19:13 nixos_laptop systemd[1]: Failed to start Network Time Synchronization.
Nov 11 20:19:13 nixos_laptop systemd[1]: systemd-timesyncd.service: Unit entered failed state.
Nov 11 20:19:13 nixos_laptop systemd[1]: systemd-timesyncd.service: Failed with result 'exit-code'.
warning: error(s) occurred while switching to the new configuration
```
### Steps to reproduce
https://gist.github.com/MrSorcus/3b6a4ef889ce82af6fb0b706f13d43bd - configuration.nix
`nixos-rebuild switch`

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
`18.03pre120031.7ebacd1a43 (Impala)`
* Nix version: (run `nix-env --version`)
`nix-env (Nix) 1.11.15`
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
`"18.03pre120031.7ebacd1a43"`
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
`build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31540

From: "chekoopa" <chekoopa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox network service is broken?
Date: Fri, 27 Apr 2018 16:08:23 +0000
Message-ID: <39609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39609
X-GitHub-Login: chekoopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

One day I've booted non-reconfigured NixOS, and it suddenly became broken. 1 and a half minute of plain wait for nothing, but fortunately networking is still functional (when set to "Bridged Adapter" mode). 
Yes, it worked before, no refreshes or upgrades were made.

``` апр 27 19:59:38 ckopo-nix systemd[1]: sys-subsystem-net-devices-vboxnet0.device: Job sys-subsystem-net-devices-vboxnet0.device/start timed out.
апр 27 19:59:38 ckopo-nix systemd[1]: Timed out waiting for device sys-subsystem-net-devices-vboxnet0.device.
апр 27 19:59:38 ckopo-nix systemd[1]: Dependency failed for Link configuration of vboxnet0.
апр 27 19:59:38 ckopo-nix systemd[1]: network-link-vboxnet0.service: Job network-link-vboxnet0.service/start failed with result 'dependency'.
апр 27 19:59:38 ckopo-nix systemd[1]: Dependency failed for Address configuration of vboxnet0.
апр 27 19:59:38 ckopo-nix systemd[1]: network-addresses-vboxnet0.service: Job network-addresses-vboxnet0.service/start failed with result 'dependency'.
апр 27 19:59:38 ckopo-nix systemd[1]: sys-subsystem-net-devices-vboxnet0.device: Job sys-subsystem-net-devices-vboxnet0.device/start failed with result 'timeout'.
```

UDP: Also, got systemd logs, hope it would help.

```[user@ckopo-nix:~]$ systemctl status vboxnet0.service
● vboxnet0.service - VirtualBox vboxnet0 Interface
   Loaded: loaded (/nix/store/1z3mi0m860bghxs8axz9pw6if2n8ss7a-unit-vboxnet0.service/vboxnet0.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Sat 2018-04-28 23:23:52 +08; 2min 36s ago
  Process: 908 ExecStopPost=/nix/store/69sdla5sqzhc0p05pq661zdsmmzllxcq-unit-script/bin/vboxnet0-post-stop (code=exited, status=1/FAILURE)
  Process: 841 ExecStart=/nix/store/y5ip6qrc0jm1a7n4wi1dnn019i0sx8av-unit-script/bin/vboxnet0-start (code=exited, status=1/FAILURE)
 Main PID: 841 (code=exited, status=1/FAILURE)

апр 28 23:23:52 ckopo-nix vboxnet0-start[841]: VBoxManage: error: Code NS_ERROR_SOCKET_FAIL (0xC1F30200) - IPC daemon socket error (extended info not available)
апр 28 23:23:52 ckopo-nix vboxnet0-start[841]: VBoxManage: error: Most likely, the VirtualBox COM server is not running or failed to start.
апр 28 23:23:52 ckopo-nix systemd[1]: vboxnet0.service: Main process exited, code=exited, status=1/FAILURE
апр 28 23:23:52 ckopo-nix vboxnet0-post-stop[908]: VBoxManage: error: Failed to create the VirtualBox object!
апр 28 23:23:52 ckopo-nix vboxnet0-post-stop[908]: VBoxManage: error: Code NS_ERROR_SOCKET_FAIL (0xC1F30200) - IPC daemon socket error (extended info not available)
апр 28 23:23:52 ckopo-nix vboxnet0-post-stop[908]: VBoxManage: error: Most likely, the VirtualBox COM server is not running or failed to start.
апр 28 23:23:52 ckopo-nix systemd[1]: vboxnet0.service: Control process exited, code=exited status=1
апр 28 23:23:52 ckopo-nix systemd[1]: Failed to start VirtualBox vboxnet0 Interface.
апр 28 23:23:52 ckopo-nix systemd[1]: vboxnet0.service: Unit entered failed state.
апр 28 23:23:52 ckopo-nix systemd[1]: vboxnet0.service: Failed with result 'exit-code'.

```

### Steps to reproduce

- have VirtualBox installed
- try rebooting or abnormal poweroffs

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.83, NixOS, 17.09.3047.8bce347f02f (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.3047.8bce347f02f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39609

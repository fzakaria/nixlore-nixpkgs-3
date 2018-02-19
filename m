From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CUPS Segfaults on Raspberry Pi 3 on Start
Date: Mon, 19 Feb 2018 00:12:54 +0000
Message-ID: <35156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35156
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a Raspberry Pi 3.  I installed NixOS following the steps from the [wiki](https://nixos.wiki/wiki/NixOS_on_ARM).  I then enabled CUPS from configuration.nix.  Upon switching to the new configuration, this warning appeared:
```
warning: the following units failed: cups.service

● cups.service - CUPS Scheduler
   Loaded: loaded (/nix/store/g00gnap962q5b2g2gsb5vsrlaic0vh2p-cups-2.2.6/lib/systemd/system/cups.service; enabled; vendor preset: enabled)
  Drop-In: /nix/store/sjg94wzf3l3ndzj9kb8dlx5lyhnbkshq-system-units/cups.service.d
           └─overrides.conf
   Active: failed (Result: protocol) since Sun 2018-02-18 14:20:08 PST; 157ms ago
     Docs: man:cupsd(8)
  Process: 6761 ExecStart=/nix/store/g00gnap962q5b2g2gsb5vsrlaic0vh2p-cups-2.2.6/sbin/cupsd -l (code=killed, signal=SEGV)
  Process: 6745 ExecStartPre=/nix/store/d77589jkjm1jdvk63crf1d4zdzshj0ib-unit-script/bin/cups-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 6761 (code=killed, signal=SEGV)

Feb 18 14:20:08 raspi cupsd[6761]: Remote access is disabled.
Feb 18 14:20:08 raspi cupsd[6761]: Loaded configuration file "/etc/cups/cupsd.conf"
Feb 18 14:20:08 raspi cupsd[6761]: Configured for up to 100 clients.
Feb 18 14:20:08 raspi cupsd[6761]: Allowing up to 100 client connections per host.
Feb 18 14:20:08 raspi cupsd[6761]: Using policy "default" as the default.
Feb 18 14:20:08 raspi cupsd[6761]: Full reload is required.
Feb 18 14:20:08 raspi systemd[1]: cups.service: Main process exited, code=killed, status=11/SEGV
Feb 18 14:20:08 raspi systemd[1]: Failed to start CUPS Scheduler.
Feb 18 14:20:08 raspi systemd[1]: cups.service: Unit entered failed state.
Feb 18 14:20:08 raspi systemd[1]: cups.service: Failed with result 'protocol'.
warning: error(s) occurred while switching to the new configuration
```
Here's the log from `journalctl -xe` after manually running `cupsd -l`:
```
# journalctl -xe
Feb 18 16:09:07 raspi cupsd[8121]: Hostname lookup for "*.631" failed.
Feb 18 16:09:08 raspi kernel: cupsd[8121]: unhandled level 0 translation fault (11) at 0x6f632e00737362, esr 0x92000004, in libcupsmime.so.1[ffffbe9d6000+5000]
Feb 18 16:09:08 raspi kernel: CPU: 3 PID: 8121 Comm: cupsd Tainted: G        W        4.15.3 #1-NixOS
Feb 18 16:09:08 raspi kernel: Hardware name: Raspberry Pi 3 Model B (DT)
Feb 18 16:09:08 raspi kernel: pstate: 20000000 (nzCv daif -PAN -UAO)
Feb 18 16:09:08 raspi kernel: pc : 0xffffbe9d8008
Feb 18 16:09:08 raspi kernel: lr : 0xffffbe9d807c
Feb 18 16:09:08 raspi kernel: sp : 0000ffffca1e2590
Feb 18 16:09:08 raspi kernel: x29: 0000ffffca1e2590 x28: 0000aaaacabff440 
Feb 18 16:09:08 raspi kernel: x27: 0000ffffca1e2cd8 x26: 0000ffffca1e2d04 
Feb 18 16:09:08 raspi kernel: x25: 0000ffffca1e3b48 x24: 0000000000000000 
Feb 18 16:09:08 raspi kernel: x23: 0000ffffca1e2d04 x22: 0000aaaacabfe770 
Feb 18 16:09:08 raspi kernel: x21: 0000aaaacabff440 x20: 0000aaaacabebaa0 
Feb 18 16:09:08 raspi kernel: x19: 6d6f632e00737362 x18: 0000000001000800 
Feb 18 16:09:08 raspi kernel: x17: 0000ffffbe9d7fe8 x16: 0000ffffbe9eae58 
Feb 18 16:09:08 raspi kernel: x15: 0000000000000000 x14: 000000000000004e 
Feb 18 16:09:08 raspi kernel: x13: 2f737075632f6269 x12: 6c2f73676f72702d 
Feb 18 16:09:08 raspi kernel: x11: 0000000000000001 x10: 0101010101010101 
Feb 18 16:09:08 raspi kernel: x9 : 786c646371633035 x8 : 7f7f7f7f7f7f7f7f 
Feb 18 16:09:08 raspi kernel: x7 : 0000555500a1d384 x6 : 4b70706c69636174 
Feb 18 16:09:08 raspi kernel: x5 : 746163696c70704b x4 : 0000ffffca1e2d04 
Feb 18 16:09:08 raspi kernel: x3 : 0000000000000000 x2 : 0000aaaacabfe770 
Feb 18 16:09:08 raspi kernel: x1 : 0000ffffca1e25b8 x0 : 0000000000000000 
Feb 18 16:09:07 raspi cupsd[8121]: Bad Listen address *.631 at line 1.
Feb 18 16:09:07 raspi cupsd[8121]: No limit for Validate-Job defined in policy default and no suitable template found.
Feb 18 16:09:07 raspi cupsd[8121]: No limit for Cancel-Jobs defined in policy default - using Pause-Printer's policy.
Feb 18 16:09:07 raspi cupsd[8121]: No limit for Cancel-My-Jobs defined in policy default - using Send-Document's policy.
Feb 18 16:09:07 raspi cupsd[8121]: No limit for Close-Job defined in policy default - using Send-Document's policy.
Feb 18 16:09:07 raspi cupsd[8121]: No limit for CUPS-Get-Document defined in policy default - using Send-Document's policy.
Feb 18 16:09:07 raspi cupsd[8121]: No JobPrivateAccess defined in policy default - using defaults.
Feb 18 16:09:07 raspi cupsd[8121]: No JobPrivateValues defined in policy default - using defaults.
Feb 18 16:09:07 raspi cupsd[8121]: No SubscriptionPrivateAccess defined in policy default - using defaults.
Feb 18 16:09:07 raspi cupsd[8121]: No SubscriptionPrivateValues defined in policy default - using defaults.
Feb 18 16:09:07 raspi cupsd[8121]: Remote access is disabled.
Feb 18 16:09:07 raspi cupsd[8121]: Loaded configuration file "/etc/cups/cupsd.conf"
Feb 18 16:09:07 raspi cupsd[8121]: Configured for up to 100 clients.
Feb 18 16:09:07 raspi cupsd[8121]: Allowing up to 100 client connections per host.
Feb 18 16:09:07 raspi cupsd[8121]: Using policy "default" as the default.
Feb 18 16:09:07 raspi cupsd[8121]: Full reload is required.
```
### Steps to reproduce

1. Insert the following configuration in `configuration.nix`:
```
services.printing.enable = true;
```
2. Rebuild and switch:
 ```
# nixos-rebuild switch
```
3. Observe error when switching configuration.

## Technical details

 - system: `"aarch64-linux"`
 - host os: `Linux 4.15.3, NixOS, 18.03pre127921.9b25b9347d9 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre127921.9b25b9347d9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35156

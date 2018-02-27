From: "ljani" <ljani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hyper-V triggered shutdown does not work
Date: Tue, 27 Feb 2018 21:09:31 +0000
Message-ID: <35902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35902
X-GitHub-Login: ljani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If I trigger a shutdown via `Stop-VM` on Hyper-V host, NixOS won't shut down. `sudo shutdown` on the guest works.

The shutdown message is successfully received and [logged](https://github.com/torvalds/linux/blob/v4.15/drivers/hv/hv_util.c#L177-L178), but nothing happens. I tracked Hyper-V's Integration Services to [call `orderly_poweroff`](https://github.com/torvalds/linux/blob/v4.15/drivers/hv/hv_util.c#L127-L130), but I'm not sure if it's ever called or what is the problem. Are there any other logs

### Steps to reproduce

- Install NixOS 18.03 guest on Hyper-V and set `virtualisation.hypervGuest.enable = true`
- Try triggering shutdown on the host by `Stop-VM` or via the shut down button in the GUI
- Wait

## Technical details

```
[jani@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.6, NixOS, 18.03pre129909.c5be8a4a236 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre129909.c5be8a4a236"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

[jani@nixos:~]$ journalctl | grep graceful
Feb 27 23:06:30 nixos kernel: hv_utils: Shutdown request received - graceful shutdown initiated
```

Also tested on `Linux 4.14.22`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35902

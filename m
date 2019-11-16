From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Suspend to RAM doesn't work with NVidia Prime / Thinkpad P1 Gen2
Date: Sat, 16 Nov 2019 12:46:22 +0000
Message-ID: <73494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73494
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On the new Lenovo Thinkpad P1 Gen 2 series (suspect its the same as X1 Extreme), when using NVidia Prime suspend to RAM no longer works. If you disable hybrid graphics in the BIOS and just use the NVidia graphics card then suspend to RAM works fine (albeit it completely kills your battery and makes the fans on your laptop go crazy).

When you do suspend to RAM in this configuration and then resume, the screen just stays black (the laptop does properly power up and the keyboard lights up). Unlike other suspend to RAM black screen problems, the only way to get out of this black screen is to physically restart the laptop with the power button, manually switching to TTY with Ctrl+Alt+F1 and doing `systemctl restart display-manager` does not work.

**To Reproduce**
Steps to reproduce the behavior:
1. Set up NVidia Prime in static mode as described here https://nixos.wiki/wiki/Nvidia
2. Press suspend to RAM
3. Wait for laptop to suspend to RAM and then resume by hitting the power button. The screen is now stuck being black.

**Expected behavior**
Resuming from suspend to RAM works (i.e. it opens your login manager)

**Additional context**
The relevant nixos configuration is here 

```yaml
boot.blacklistedKernelModules = [ "nouveau" ];
hardware.nvidia = {
  modesetting.enable = true;
  optimus_prime = {
    enable = true;
    nvidiaBusId = "PCI:1:0.0";
    intelBusId = "PCI:0:2.0";
  };
};
services.xserver.videoDrivers = [ "intel" "nvidiaBeta" ];
```

Archlinux has a good resource https://wiki.archlinux.org/index.php/Lenovo_ThinkPad_X1_Extreme_(Gen_2) . According to their documentation the latest nvidia beta drivers should just work fine (Prime Offloading should also work although that is covered by this PR https://github.com/NixOS/nixpkgs/pull/66601 )

@eadwu Noted that the most likely reason behind this is that Nixos uses default power management rather than one based on systemd. For nvidia its recommended to use the systemd power management (more info here https://download.nvidia.com/XFree86/Linux-x86_64/435.17/README/powermanagement.html)

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.11, NixOS, 20.03pre201791.c1966522d7d (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre201791.c1966522d7d"`
 - channels(mdedetrich): `"nixpkgs-20.03pre201329.f1682a7f126"`
 - nixpkgs: `/home/mdedetrich/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:  [ "services.xserver.videoDrivers" "hardware.nvidia" "boot.blacklistedKernelModules" ]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73494

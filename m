From: "vandr0iy" <vandr0iy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM black screen after second reboot
Date: Tue, 24 Mar 2020 08:44:34 +0000
Message-ID: <83269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83269
X-GitHub-Login: vandr0iy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Basically, SDDM starts on first reboot, everything works as intended. Then, on *second* reboot SDDM refuses to start because:
```
Mar 24 09:20:45 finwe sddm[4518]: Setting default cursor
Mar 24 09:20:45 finwe sddm[4518]: Could not setup default cursor
Mar 24 09:20:45 finwe sddm[4518]: Running display setup script  "/nix/store/mcsl6l58ixwvn6dfmzm3cdksz3h2qn8h-Xsetup"
Mar 24 09:20:45 finwe X[4520]: (--) NVIDIA(GPU-0): BenQ LCD (DFP-5): connected
Mar 24 09:20:45 finwe X[4520]: (--) NVIDIA(GPU-0): BenQ LCD (DFP-5): Internal DisplayPort
Mar 24 09:20:45 finwe X[4520]: (--) NVIDIA(GPU-0): BenQ LCD (DFP-5): 1440.0 MHz maximum pixel clock
Mar 24 09:20:45 finwe X[4520]: (--) NVIDIA(GPU-0):
Mar 24 09:20:45 finwe sddm[4518]: Display server started.
Mar 24 09:20:45 finwe sddm[4518]: Socket server starting...
Mar 24 09:20:45 finwe sddm[4518]: Socket server started.
Mar 24 09:20:45 finwe sddm[4518]: Loading theme configuration from "/run/current-system/sw/share/sddm/themes/breeze/theme.conf"
Mar 24 09:20:45 finwe sddm[4518]: Greeter starting...
Mar 24 09:20:45 finwe sddm[4518]: Adding cookie to "/var/run/sddm/{ffffffff-ffff-4fff-bfff-ffffffffffff}"
Mar 24 09:20:45 finwe sddm-helper[4533]: This application is not supposed to be executed manually
Mar 24 09:20:45 finwe sddm[4518]: Auth: sddm-helper exited with 3
Mar 24 09:20:45 finwe sddm[4518]: Greeter stopped.
```
I initially thought it's due to my settings, but then I just tried to reboot a clean installation of nixos 19.09 twice, and got this anyways. To get back to a usable state I had to switch to lightdm.

**To Reproduce**
Steps to reproduce the behavior:
1. install nixos 19.09
2. reboot twice

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.109, NixOS, 19.09.2284.bf7c0f0461e (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

CPU: AMD Ryzen 7 3700X 8- (16) @ 3.600GHz 
GPU: NVIDIA GeForce GTX 1080 Ti 
Memory: 32100MiB 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83269

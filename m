From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grsecurity: Out-of-box experience
Date: Sat, 07 May 2016 18:38:14 +0000
Message-ID: <15293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15293
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After switching to the grsecurity kernel with desktop profile, not very many of my daily applications seem to work anymore.

Most importantly, I have to reboot and choose a prior generation to get off the kernel. `nixos-rebuild switch` will fail every time.

Chromium refuses because it cannot properly sandbox.

All of these issues may be user errors, I don't know. But @joachifm had asked me to open this as a bug as the OOB experience is quite poor.
### Steps to reproduce
- Switch `kernelPackages = pkgs.linuxPackages_latest;` to `kernelPackages = pkgs.linuxPackages_grsec_desktop_4_5;` in `configuration.nix`, `nixos-rebuild switch`, reboot.
- `nix-env -i <ANYTHING>` or change the configuration (i.e. switch back to the normal "latest" kernel) and `nixos-rebuild switch`

Both will have similar output to this:
```
[Sat 16/05/07 14:53 UTC][pts/0][x86_64/linux-gnu/4.5.3-grsec][5.2]
<root@nixus:~>
zsh 1241 # nixos-rebuild switch
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/d28r2ck82j4f8wm999wwqfli41mzdpdv-etc-nixos.conf.drv
  /nix/store/z571d4zz6k7zl1ybz6mg37z3qznbgk6c-unit-systemd-sysctl.service.drv
  /nix/store/48y2vgy5c8jynq5v5cwxm7w47mkjwhbn-system-units.drv
  /nix/store/0hgxcb1vkylh6hxv6fbqyb8h2hhrpihr-etc.drv
  /nix/store/25yw44zlik8libs2azhiww18qhpqkq8q-nixos-system-nixus-16.09pre82794.e936f7d.drv
building path(s) ‘/nix/store/8zjwnq7j0w892g5djsn7asd55yixw95z-etc-nixos.conf’
error: while setting up the build environment: cannot unmount real root filesystem: Operation not permitted
```
The journal has more details:
```
May 07 14:54:09 nixus kernel: grsec: use of CAP_SYS_ADMIN in chroot denied for /nix/store/bg1h0brg33pzs8r72iv6cwiml8kv66s5-nix-1.11.2/bin/nix-daemon[nix-daemon:1292] uid/euid:0/0 gid/egid:0/0, parent /nix/store/bg1h0brg33pzs8r72iv6cwiml8k
```
Chromium prints this into the journal, just like Dropbox.
```
May 07 14:50:46 nixus kernel: grsec: denied resource overstep by requesting 26 for RLIMIT_NICE against limit 0 for /nix/store/788kcc4ygxs5qnggrapmprbjr59lpcza-chromium-49.0.2623.110/libexec/chromium/chromium[chromium:1105]
```
## Technical details
- System: 16.09pre81686.f1675d9 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre82794.e936f7d"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15293

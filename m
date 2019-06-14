From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pulseaudio no longer working
Date: Fri, 14 Jun 2019 07:24:32 +0000
Message-ID: <63112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63112
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm on `nixos-unstable` channel, and since I've updated to the latest version, my audio is not working. I'm using xfce4 + i3.

The log is :

```
Jun 13 16:36:19 hermes systemd[1054]: Starting Sound Service...
Jun 13 16:36:21 hermes systemd[1054]: Started Sound Service.
Jun 13 16:39:58 hermes systemd[1054]: Starting Sound Service...
Jun 13 16:39:58 hermes pulseaudio[2849]: E: [pulseaudio] pid.c: Daemon already running.
Jun 13 16:39:58 hermes pulseaudio[2849]: E: [pulseaudio] main.c: pa_pid_file_create() failed.
Jun 13 16:39:58 hermes systemd[1054]: pulseaudio.service: Main process exited, code=exited, status=1/FAILURE
Jun 13 16:39:58 hermes systemd[1054]: pulseaudio.service: Failed with result 'exit-code'.
Jun 13 16:39:58 hermes systemd[1054]: Failed to start Sound Service.
Jun 13 16:39:58 hermes systemd[1054]: pulseaudio.service: Service RestartSec=500ms expired, scheduling restart.
Jun 13 16:39:58 hermes systemd[1054]: pulseaudio.service: Scheduled restart job, restart counter is at 1.
Jun 13 16:39:58 hermes systemd[1054]: Stopped Sound Service.
Jun 13 16:39:58 hermes systemd[1054]: Starting Sound Service...
Jun 13 16:39:58 hermes pulseaudio[2859]: E: [pulseaudio] pid.c: Daemon already running.
Jun 13 16:39:58 hermes pulseaudio[2859]: E: [pulseaudio] main.c: pa_pid_file_create() failed.
Jun 13 16:39:58 hermes systemd[1054]: pulseaudio.service: Main process exited, code=exited, status=1/FAILURE
Jun 13 16:39:58 hermes systemd[1054]: pulseaudio.service: Failed with result 'exit-code'.
Jun 13 16:39:58 hermes systemd[1054]: Failed to start Sound Service.
Jun 13 16:39:59 hermes systemd[1054]: pulseaudio.service: Service RestartSec=500ms expired, scheduling restart.
Jun 13 16:39:59 hermes systemd[1054]: pulseaudio.service: Scheduled restart job, restart counter is at 2.
Jun 13 16:39:59 hermes systemd[1054]: Stopped Sound Service.
Jun 13 16:39:59 hermes systemd[1054]: Starting Sound Service...
Jun 13 16:39:59 hermes pulseaudio[2860]: E: [pulseaudio] pid.c: Daemon already running.
Jun 13 16:39:59 hermes pulseaudio[2860]: E: [pulseaudio] main.c: pa_pid_file_create() failed.
Jun 13 16:39:59 hermes systemd[1054]: pulseaudio.service: Main process exited, code=exited, status=1/FAILURE
Jun 13 16:39:59 hermes systemd[1054]: pulseaudio.service: Failed with result 'exit-code'.
Jun 13 16:39:59 hermes systemd[1054]: Failed to start Sound Service.
Jun 13 16:40:00 hermes systemd[1054]: pulseaudio.service: Service RestartSec=500ms expired, scheduling restart.
Jun 13 16:40:00 hermes systemd[1054]: pulseaudio.service: Scheduled restart job, restart counter is at 3.
Jun 13 16:40:00 hermes systemd[1054]: Stopped Sound Service.
Jun 13 16:40:00 hermes systemd[1054]: Starting Sound Service...
Jun 13 16:40:00 hermes pulseaudio[2861]: E: [pulseaudio] pid.c: Daemon already running.
Jun 13 16:40:00 hermes pulseaudio[2861]: E: [pulseaudio] main.c: pa_pid_file_create() failed.
Jun 13 16:40:00 hermes systemd[1054]: pulseaudio.service: Main process exited, code=exited, status=1/FAILURE
Jun 13 16:40:00 hermes systemd[1054]: pulseaudio.service: Failed with result 'exit-code'.
Jun 13 16:40:00 hermes systemd[1054]: Failed to start Sound Service.
Jun 13 16:40:01 hermes systemd[1054]: pulseaudio.service: Service RestartSec=500ms expired, scheduling restart.
Jun 13 16:40:01 hermes systemd[1054]: pulseaudio.service: Scheduled restart job, restart counter is at 4.
Jun 13 16:40:01 hermes systemd[1054]: Stopped Sound Service.
Jun 13 16:40:01 hermes systemd[1054]: Starting Sound Service...
Jun 13 16:40:01 hermes pulseaudio[2863]: E: [pulseaudio] pid.c: Daemon already running.
Jun 13 16:40:01 hermes pulseaudio[2863]: E: [pulseaudio] main.c: pa_pid_file_create() failed.
Jun 13 16:40:01 hermes systemd[1054]: pulseaudio.service: Main process exited, code=exited, status=1/FAILURE
Jun 13 16:40:01 hermes systemd[1054]: pulseaudio.service: Failed with result 'exit-code'.
Jun 13 16:40:01 hermes systemd[1054]: Failed to start Sound Service.
Jun 13 16:40:01 hermes systemd[1054]: pulseaudio.service: Service RestartSec=500ms expired, scheduling restart.
Jun 13 16:40:01 hermes systemd[1054]: pulseaudio.service: Scheduled restart job, restart counter is at 5.
Jun 13 16:40:01 hermes systemd[1054]: Stopped Sound Service.
Jun 13 16:40:01 hermes systemd[1054]: pulseaudio.service: Start request repeated too quickly.
Jun 13 16:40:01 hermes systemd[1054]: pulseaudio.service: Failed with result 'exit-code'.
Jun 13 16:40:01 hermes systemd[1054]: Failed to start Sound Service.
```

If I roll back to the previous generation, it works. Here is the content of my working generation in `/boot/loader/entries/`: 
```
title NixOS
version Generation 327 NixOS 19.09.git.1dc26c3, Linux Kernel 4.19.48, Built on 2019-06-07
linux /efi/nixos/gs2w3h2bh8ijf64w76i28fdm1b9hll41-linux-4.19.48-bzImage.efi
initrd /efi/nixos/i3yhhq578llzx29ka5gi6qa6hdy0q0s2-initrd-linux-4.19.48-initrd.efi
options systemConfig=/nix/store/fdmmbpw9ddijiyc08v17gfqd08aw84ki-nixos-system-hermes-19.09.git.1dc26c3 init=/nix/store/fdmmbpw9ddijiyc08v17gfqd08aw84ki-nixos-system-hermes-19.09.git.1dc26c3/init loglevel=4
machine-id c7a12c3b528541a288f7aadd812d94ab
```

Here is the one that is not working:
```
title NixOS
version Generation 328 NixOS 19.09.git.168d103, Linux Kernel 4.19.48, Built on 2019-06-10
linux /efi/nixos/9q7x71w8hflqal6zdp93anhx0mydqknb-linux-4.19.48-bzImage.efi
initrd /efi/nixos/c0c78izv0g25b31brl40vngj236c2awy-initrd-linux-4.19.48-initrd.efi
options systemConfig=/nix/store/9qpf2chnwf4p3kiw0izkhxgn3v9vh8aq-nixos-system-hermes-19.09.git.168d103 init=/nix/store/9qpf2chnwf4p3kiw0izkhxgn3v9vh8aq-nixos-system-hermes-19.09.git.168d103/init loglevel=4
machine-id c7a12c3b528541a288f7aadd812d94ab
```

I've upgraded since the to the newest git commit `98e3b90`, still the same 

### Steps to reproduce

- Reboot the system based on git commit `168d103`
- pulseaudio doesn't work
- there is no audio whatsoever
- the mic doesn't work


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.48, NixOS, 19.09.git.1dc26c3 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(karol): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63112

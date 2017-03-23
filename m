From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Virtualbox VMs unable to open Pulseaudio device
Date: Thu, 23 Mar 2017 23:09:28 +0000
Message-ID: <24259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24259
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Virtualbox VMs fail to initialise audio:
```
No audio devices could be opened. Selecting the NULL audio backend with the consequence that no sound is audible.

Error ID: 
HostAudioNotResponding
Severity:
Warning
```
`~/Virtualbox VMs/<vm name>/Logs/VBox.log` contains:
```
...
00:00:00.743946 Audio: Initializing PulseAudio driver
00:00:00.743950 Audio: Using VBox 5.0.x audio code!
00:00:00.746462 rtldrNativeLoad: dlopen('libpulse.so.0', RTLD_NOW | RTLD_LOCAL) failed: libpulse.so.0: cannot open shared object file: No such file or directory
00:00:00.746473 audioLoadPulseLib: Failed to load library libpulse.so.0
00:00:00.746475 PulseAudio: Failed to load the PulseAudio shared library! Error VERR_FILE_NOT_FOUND
00:00:00.746504 Audio: Initializing NULL driver
00:00:00.746507 Audio: Using VBox 5.0.x audio code!
00:00:00.746509 Audio: Host audio backend supports 1 output streams and 2 input streams at once
00:00:00.746520 VM: Raising runtime error 'HostAudioNotResponding' (fFlags=0x0)
00:00:00.746524 Console: VM runtime error: fatal=false, errorID=HostAudioNotResponding message="No audio devices could be opened. Selecting the NULL audio backend with the consequence that no sound is audible"
```
### Steps to reproduce
```nix
virtualisation.virtualbox.host.enable = true;
nixpkgs.config.virtualbox.pulseSupport = true;
```
Create and start a VM in Virtualbox.

## Technical details
* System: NixOS `master` `a3b3a7ffb18e6abd33cd30206791e0cfd29a48d4`
* Nix version: `1.11.7`
* Nixpkgs version: `a3b3a7ffb18e6abd33cd30206791e0cfd29a48d4`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24259

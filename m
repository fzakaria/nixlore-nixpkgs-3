From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: auto-optimise-store causes make-disk-image.nix to fail
Date: Thu, 02 Aug 2018 18:17:35 +0000
Message-ID: <44375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44375
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With `auto-optimise-store = true`, the VM image process fails to make disk images. I dug into one of the failed images and `/nix/store/.links` takes up half the available space. Each file in /nix/store has a unique inode (but most have matching shasum), so somewhere in the copying process, hard links aren't being preserved. I have a hunch that in https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/make-disk-image.nix#L185 , cptofs doesn't have the ability to reproduce hard links.

### Steps to reproduce
```
0yoga:~% nix-build   '<nixpkgs/nixos>' -A config.system.build.amazonImage --arg configuration "{ imports = [ <nixpkgs/nixos/maintainers/scripts/ec2/amazon-image.nix> ]; }"

trace: warning: You don't have `system.nixos.stateVersion` explicitly set. Expect things to break.
these derivations will be built:
 <snip>
Setting interval between checks to 0 seconds
Setting time filesystem last checked to Thu Aug  2 16:51:19 2018

[    2.652274] reboot: Power down
/nix/store/1x59bczsx5v8nn4jjiaqzqcnmpxn28in-nixos-disk-image
0yoga:~% nix show-config --json  | jq '.["auto-optimise-store"].value'
false
<change system config>
0yoga:~% nix-build   '<nixpkgs/nixos>' -A config.system.build.amazonImage --arg configuration "{ imports = [ <nixpkgs/nixos/maintainers/scripts/ec2/amazon-image.nix> ]; }"

trace: warning: You don't have `system.stateVersion` explicitly set. Expect things to break.
these derivations will be built:
<snip>
copying path '/nix/store/kn1nl07hxkmmfv30cigb8w1r1928lr9m-dbus-1' to 'local'...
copying path '/nix/store/3i3czrjb1nsahijksvp7ibwy6ff8fzqv-unit-dbus.service' to 'local'...
copying path '/nix/store/sx9594wyb1p1fygvrdrqr0ss3lvdbg8a-unit-dbus.service' to 'local'...
copying path '/nix/store/ywnj4bpbpx5nrp3vy6al8cj35v6k99q6-user-units' to 'local'...
copying path '/nix/store/d1g0lz166y4ihfbwkji317qj0jq5vii7-system-units' to 'local'...
copying path '/nix/store/w7yfpy0aa3xvrhyhbmbn4x8ihl9livzh-etc' to 'local'...
copying path '/nix/store/91d0xg2v360h4nmfz3h141rw2z22n28p-nixos-system-unnamed-18.09pre147850.2428f5dda13' to 'local'...
copying channel...
installation finished!
copying staging root to image...
[    0.000000] Linux version 4.15.0 (nixbld@) (gcc version 7.3.0 (GCC)) #1 Thu Jul 26 21:50:43 UTC 2018
<snip>
[    1.388085] Btrfs loaded, crc32c=crc32c-generic
[    1.388152] Warning: unable to open an initial console.
[    1.388167] This architecture does not have kernel memory protection.
[    1.388806] EXT4-fs (vda1): mounted filesystem with ordered data mode. Opts:
[    2.545115] random: crng init done
error writing file: No space left on device
[   16.173540] reboot: Restarting system
error processing entry /tmp/nix-build-nixos-disk-image.drv-0/root/nix/store/vg1631paf6d861pqkadk9q7vzz8nvsk9-aws-sdk-cpp-1.4.82/lib/libaws-cpp-sdk-core.so, aborting
error processing entry /tmp/nix-build-nixos-disk-image.drv-0/root/nix/store/vg1631paf6d861pqkadk9q7vzz8nvsk9-aws-sdk-cpp-1.4.82/lib, aborting
error processing entry /tmp/nix-build-nixos-disk-image.drv-0/root/nix/store/vg1631paf6d861pqkadk9q7vzz8nvsk9-aws-sdk-cpp-1.4.82, aborting
error processing entry /tmp/nix-build-nixos-disk-image.drv-0/root/nix/store, aborting
error processing entry /tmp/nix-build-nixos-disk-image.drv-0/root/nix, aborting
builder for '/nix/store/6gkm5k37yg57d3k9w2p9v3jr8szpyd92-nixos-disk-image.drv' failed with exit code 228
error: build of '/nix/store/6gkm5k37yg57d3k9w2p9v3jr8szpyd92-nixos-disk-image.drv' failed
100yoga:~% nix show-config --json  | jq '.["auto-optimise-store"].value'
true
```
## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.12, NixOS, 18.09pre147850.2428f5dda13 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.09pre147850.2428f5dda13"`
 - channels(cransom): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44375

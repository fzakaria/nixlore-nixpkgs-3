From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia.nix provides wrong udev when nvidia is card1
Date: Thu, 14 May 2020 02:16:07 +0000
Message-ID: <87788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87788
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On my system the nvidia card is `/dev/dri/card1`. However the udev rules create `/dev/nvidia1` and `/dev/nvidia1`. 

**To Reproduce**
1. Have system where nvidia is card1
2. Enable nvidia configuration.nix
3. Reboot system and try to use card (e.g. run nvidia-smi)

**Expected behavior**
`/dev/nvidia0` is created

**Screenshots**
```
$ nvidia-smi 
No devices were found
$ ls /dev/nvidia*
/dev/nvidia1  /dev/nvidiactl       /dev/nvidia-uvm
/dev/nvidia2  /dev/nvidia-modeset  /dev/nvidia-uvm-tools
```

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@baracoder @matthewbauer 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.39, NixOS, 20.03.1822.5adf2a6c116 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1822.5adf2a6c116"`
 - channels(mpiechotka): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
```yaml
attribute: pkgs.linuxPackages.nvidia_x11
module: hardware.nvidia
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87788

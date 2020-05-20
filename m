From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcec fails to communicate via HDMI-CEC on Raspberry Pi 3B
Date: Wed, 20 May 2020 09:43:53 +0000
Message-ID: <88299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88299
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`libcec` fails to communicate with HDMI on Raspberry Pi 3B.

Build information reports no `RPi` support:

```
# cec-client -i
libCEC version: 4.0.4,  compiled on Sun May 10 17:39:07 UTC 2020 by nixbld on Linux 4.19.116 (aarch64), features: P8_USB, DRM, P8_detect
```

An example of a libcec build having `RPi` in its feature list:

```
libCEC version: 4.0.3, git revision: libcec-4.0.3, compiled on Tue Nov  5 21:42:57 UTC 2019 by root@c6a286913f8d on Linux 4.14.98-v7 (armv7l), features: P8_USB, DRM, P8_detect, RPi
```

From what I gather from the links below, it appears sufficient to build `libcec` against `libraspberrypi` with `cmake`'s `-DRPI_INCLUDE_DIR=` and `-DRPI_LIB_DIR=`.

**To Reproduce**
Steps to reproduce the behavior:
1. boot Pi 3B on nixos
2. nix-env -iA nixos.libcec
3. echo 'scan' | cec-client -s -d 1

**Expected behavior**

Should list HDMI-CEC compatible devices. Example:

```
# echo 'scan' | cec-client -s -d 1
opening a connection to the CEC adapter...
requesting CEC bus information ...
CEC bus information
===================
device #0: TV
address:       0.0.0.0
active source: no
vendor:        Samsung
osd string:    TV
CEC version:   1.4
power status:  on
language:      eng

device #1: Recorder 1
address:       1.0.0.0
active source: no
vendor:        Pulse Eight
osd string:    CECTester
CEC version:   1.4
power status:  on
language:      eng

currently active source: unknown (-1)
```

**Screenshots**

```
# echo 'scan' | cec-client -s -d 1
autodetect FAILED
```

**Additional context**

- `cec-client` usage: https://www.linuxuprising.com/2019/07/raspberry-pi-power-on-off-tv-connected.html
- Similar issue at Home Assistant, tracing to the cause: https://github.com/home-assistant/hassio-addons/issues/815
- Reference to the change that enables Raspberry Pi support in `libcec` fo Home Assistant: https://github.com/home-assistant/hassio-addons/commit/7e6adcab3280f458172d6d6a5653276c16f80107

**Notify maintainers**

@tkerber 

**Metadata**

```
# nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/xb1mym4yd3azdv5gz48r969qhyqxlqrr-bash-interactive-4.4-p23-dev
copying path '/nix/store/xb1mym4yd3azdv5gz48r969qhyqxlqrr-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"aarch64-linux"`
 - host os: `Linux 5.6.13, NixOS, 20.03.1879.91cdcf31357 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1879.91cdcf31357"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nixos.libcec
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88299

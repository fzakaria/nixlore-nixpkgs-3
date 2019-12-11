From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Teensyduino package contains broken teensy-loader
Date: Wed, 11 Dec 2019 23:46:50 +0000
Message-ID: <75537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75537
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The Teensyduino package contains a broken "teensy" binary (i.e. the Teensy Loader.)

It looks like there are libs missing from the resulting binary meaning code cannot be uploaded to the Teensy device.

```
$ ./teensy
./teensy: error while loading shared libraries: libcairo.so.2: cannot open shared object file: No such file or directory
```

**To Reproduce**
Steps to reproduce the behavior:
1. Install Teensyduino
2. Navigate to package directory
3. Try to launch ./share/arduino/hardware/tools/teensy

**Expected behavior**
The binary should launch properly and without errors.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.1, NixOS, 20.03pre204199.3140fa89c51 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre204199.3140fa89c51, nixos-small-20.03pre202450.96c374f3bd1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75537

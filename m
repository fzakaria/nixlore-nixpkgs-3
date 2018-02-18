From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-cryptsetup-generator doesn't build for Systemd 237
Date: Sun, 18 Feb 2018 10:38:57 +0000
Message-ID: <35097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35097
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nix-build -A systemd-cryptsetup-generator` fails with the following error since eb862c48ddc288243c5447e8decc623b10ef165c#diff-dd830f049b8e42facd9261dc425529f1:

```
Build targets in project: 1425
Found ninja-1.8.2 at /nix/store/d6xvh2izw38695d4dvib2f02nrd0hsn9-ninja-1.8.2/bin/ninja
building
make: *** No rule to make target 'built-sources'.  Stop.
builder for ‘/nix/store/881ggfjna4hbsffa1z1353r3fmk4zk8g-systemd-cryptsetup-generator.drv’ failed with exit code 2
error: build of ‘/nix/store/881ggfjna4hbsffa1z1353r3fmk4zk8g-systemd-cryptsetup-generator.drv’ failed
```

### Steps to reproduce

`nix-build -A systemd-cryptsetup-generator` on master

## Technical details

The systemd build system changed to meson but the systemd-cryptsetup-generator was not updated.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35097

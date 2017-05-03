From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS unstable fails to build warlock
Date: Wed, 03 May 2017 03:43:10 +0000
Message-ID: <25470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25470
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
running egg_info
writing requirements to warlock.egg-info/requires.txt
writing warlock.egg-info/PKG-INFO
writing top-level names to warlock.egg-info/top_level.txt
writing dependency_links to warlock.egg-info/dependency_links.txt
reading manifest file 'warlock.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
writing manifest file 'warlock.egg-info/SOURCES.txt'
Copying warlock.egg-info to build/bdist.linux-x86_64/wheel/warlock-1.2.0-py2.7.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/warlock-1.2.0.dist-info/WHEEL
installing
/tmp/nix-build-python2.7-warlock-1.2.0.drv-0/warlock-1.2.0/dist /tmp/nix-build-python2.7-warlock-1.2.0.drv-0/warlock-1.2.0
Processing ./warlock-1.2.0-py2.py3-none-any.whl
Requirement already satisfied: jsonschema<3,>=0.7 in /nix/store/6cvp8v15virzaadpyiqc5bsxv6vg1r6r-python2.7-jsonschema-2.5.1/lib/python2.7/site-packages (from warlock==1.2.0)
Requirement already satisfied: jsonpatch<2,>=0.10 in /nix/store/8kki25mznddiv5wvjwrcawjm931rhpjc-python2.7-jsonpatch-1.11/lib/python2.7/site-packages (from warlock==1.2.0)
Processing ./stevedore-1.7.0-py2.py3-none-any.whl
Requirement already satisfied: six in /nix/store/m0apm5s8w43q8r9q9ciz3xj6vvxj5xci-python2.7-six-1.10.0/lib/python2.7/site-packages (from warlock==1.2.0)
Requirement already satisfied: functools32; python_version == "2.7" in /nix/store/pb415bpgr4gliq3k4l7i65xcq26bjvqv-python2.7-functools32-3.2.3-2/lib/python2.7/site-packages (from jsonschema<3,>=0.7->warlock==1.2.0)
Requirement already satisfied: jsonpointer>=1.9 in /nix/store/a1f0h5q27gy8aznyn306dqispabjds08-python2.7-jsonpointer-1.9/lib/python2.7/site-packages (from jsonpatch<2,>=0.10->warlock==1.2.0)
Installing collected packages: warlock
Successfully installed warlock-1.2.0
/tmp/nix-build-python2.7-warlock-1.2.0.drv-0/warlock-1.2.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7wfg41kzmvv5zgf2arcicf481pfnqngs-python2.7-warlock-1.2.0
stripping (with flags -S) in /nix/store/7wfg41kzmvv5zgf2arcicf481pfnqngs-python2.7-warlock-1.2.0/lib
patching script interpreter paths in /nix/store/7wfg41kzmvv5zgf2arcicf481pfnqngs-python2.7-warlock-1.2.0
Requirement already satisfied: argparse in /nix/store/xd23v7nwcy15mka9qnbqbgb8sl36ihwg-python2.7-argparse-1.4.0/lib/python2.7/site-packages (from stevedore==1.7.0)
Collecting pbr<2.0,>=1.3 (from stevedore==1.7.0)
  Could not find a version that satisfies the requirement pbr<2.0,>=1.3 (from stevedore==1.7.0) (from versions: )
No matching distribution found for pbr<2.0,>=1.3 (from stevedore==1.7.0)
builder for ‘/nix/store/v54s56rk8zhhvnivrzc5h1massz8j45q-python2.7-stevedore-1.7.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/gd7xka1hm9g7zbd1c64hprzkwg5p5pba-python2.7-keystoneauth1-1.1.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/id6im6hcljvjvi46jv87c5q4czhrf8qn-python2.7-keystoneclient-1.8.1.drv’: 1 dependencies couldn't bebuilt
cannot build derivation ‘/nix/store/gm77j3i4cq30wky924b7g2qfkshnkgi4-python2.7-oslo.config-2.5.0.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/0031v1s9jp595p8xh4ygkv3wy3fa72c9-qemu.conf’
building path(s) ‘/nix/store/rvcc67yvgpdamaggxlnshjch7mahs2n6-reader.conf’
cannot build derivation ‘/nix/store/vbbvjiwc4vjqnir8h37y7npxksilscsj-python2.7-glanceclient-1.1.0.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/902mimp2bhq5bp1gmwl82z1v4nc54176-reload-container’
cannot build derivation ‘/nix/store/jpl3f0i25z9ygidqfcswk1ahmb8nkxgm-virt-manager-1.4.1.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/aq70bfm3l0xxghiazv4sbxc1hmzm8g3g-virtualbox-5.1.18’, ‘/nix/store/l4rm3910fbl0dfnys66a4bipy8hr3iaw-virtualbox-5.1.18-modsrc’
cannot build derivation ‘/nix/store/cximrlmvc4n72qrdxy8xzgrwd3mp9583-system-path.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/nz6mx3h43jqc2w42n804rw5i585n6vfa-systemd-user.pam’
building path(s) ‘/nix/store/4pnaffan4vni15yjkrccdri2kg32d89d-torrc’
building path(s) ‘/nix/store/fpnxfzb3i0vbzz6yhrb269v8mx5r866v-torsocks.conf’
building path(s) ‘/nix/store/x2ps4k2l83gn48h001czapfd7lm8d9sa-udev-rules’
cannot build derivation ‘/nix/store/z1lhwyca1phv6bb8lgd6l3c9h0w6dv4k-nixos-system-subi-17.09pre106801.207a0af06a.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/z1lhwyca1phv6bb8lgd6l3c9h0w6dv4k-nixos-system-subi-17.09pre106801.207a0af06a.drv’ failed
```
* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

17.09pre106299.7f3b857d0d (Hummingbird)

* Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.9

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"17.09pre106801.207a0af06a"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25470

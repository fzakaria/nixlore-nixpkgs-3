From: "dwagenk" <dwagenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sane-airscan: output library missing the version suffix, fixed upstream
Date: Tue, 12 May 2020 23:13:16 +0000
Message-ID: <87706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87706
X-GitHub-Login: dwagenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
SANE does not find the backend

**To Reproduce**
Steps to reproduce the behavior:
1. add  `sane-airscan` backend to `hardware.sane.extraBackends`
2. run `SANE_DEBUG_DLL=2 scanimage -L`
3. observe the  `[dll] load: couldn't find backend 'airscan' (No such file or directory)` error

**Expected behavior**
SANE loads the airscan backend.

**Screenshots**
Listing of symlinks to SANE-Backends:
```bash
ll $LD_LIBRARY_PATH                                                                                                                                  
total 1428                                                                                                                                                                                    
# [...]
/xhvl6yg66iz58qbhilhdgagayiiazyc2-sane-backends-1.0.28/lib/sane/libsane-agfafocus.la              
lrwxrwxrwx 1 root root  94 Jan  1  1970 libsane-agfafocus.so -> /nix/store/xhvl6yg66iz58qbhilhdgagayiiazyc2-sane-backends-1.0.28/lib/sane/libsane-agfafocus.so
lrwxrwxrwx 1 root root  96 Jan  1  1970 libsane-agfafocus.so.1 -> /nix/store/xhvl6yg66iz58qbhilhdgagayiiazyc2-sane-backends-1.0.28/lib/sane/libsane-agfafocus.so.1
lrwxrwxrwx 1 root root 101 Jan  1  1970 libsane-agfafocus.so.1.0.28 -> /nix/store/xhvl6yg66iz58qbhilhdgagayiiazyc2-sane-backends-1.0.28/lib/sane/libsane-agfafocus.so.1.0.28
lrwxrwxrwx 1 root root  91 Jan  1  1970 libsane-airscan.so -> /nix/store/lmaxxpfdp2k0gjwbxy7m2msc6pv08qh7-sane-airscan-0.9.17/lib/sane/libsane-airscan.so                 
lrwxrwxrwx 1 root root  90 Jan  1  1970 libsane-apple.la -> /nix/store/xhvl6yg66iz58qbhilhdgagayiiazyc2-sane-backends-1.0.28/lib/sane/libsane-apple.la                  
lrwxrwxrwx 1 root root  90 Jan  1  1970 libsane-apple.so -> /nix/store/xhvl6yg66iz58qbhilhdgagayiiazyc2-sane-backends-1.0.28/lib/sane/libsane-apple.so    
lrwxrwxrwx 1 root root  92 Jan  1  1970 libsane-apple.so.1 -> /nix/store/xhvl6yg66iz58qbhilhdgagayiiazyc2-sane-backends-1.0.28/lib/sane/libsane-apple.so.1    
# [...]
```

**Additional context**
`libsane-airscan.so` is missing the version suffix, so SANE does not use the library. The issue has been fixed on upstream master, but no new version has been released yet. Should we just update the package via commit-hash (it's still in early development anyhow), or wait for the next release for updating it? Using https://github.com/alexpevzner/sane-airscan/commit/fbf33ec5821716fd81b40bb60c3a595b77ed5338 in my local nixpkgs fixes the problem.

**Notify maintainers**
@zaninime 

**Metadata**
```bash
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.39, NixOS, 20.03.1822.5adf2a6c116 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1822.5adf2a6c116, nixos-unstable-20.09pre222244.22a3bf9fb9e"`
 - channels(dwagenk): `"nixos-19.09.2426.9237a09d8ed, nixos-unstable-20.09pre222244.22a3bf9fb9e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: sane-airscan
# a list of nixos modules affected by the problem
module: services.hardware.sane
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87706

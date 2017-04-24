From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: irrlicht depends on libX11.so.6 but doesn't have appropriate runpath entry
Date: Mon, 24 Apr 2017 09:58:51 +0000
Message-ID: <25172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25172
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ readelf -d /nix/store/5w9jnm7dis4y9lp9l909pmbzabiz1yqn-irrlicht-1.8-svn-5104/lib/libIrrlicht.so

Dynamic section at offset 0x573cc8 contains 31 entries:
  Tag        Type                         Name/Value
 0x0000000000000001 (NEEDED)             Shared library: [libGL.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libXxf86vm.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libstdc++.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libm.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libgcc_s.so.1]
 0x0000000000000001 (NEEDED)             Shared library: [libc.so.6]
 0x0000000000000001 (NEEDED)             Shared library: [libX11.so.6]
 0x000000000000000e (SONAME)             Library soname: [libIrrlicht.so.1.8]
 0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/f1pc1imri9rarz9a46l78ivjdm3kh07x-mesa-17.0.2/lib:/nix/store/6pihwbcsvihr66f5x7vfpl3pvww0g9y6-libXxf86vm-1.1.4/lib:/nix/store/7crrmih8c52r8fbnqb933dxrsp44md93-glibc-2.25/lib:/nix/store/89bjrnjb8c9vvhzb92fz832x6fwg3kbj-gcc-5.4.0-lib/lib]
```

This causes issues when trying to link applications with it.


## Technical details
- System: 17.03.1033.99dfb6dce3 (Gorilla)
- Nix version: nix-env (Nix) 1.11.8
- Nixpkgs version: "17.03.1033.99dfb6dce3"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25172

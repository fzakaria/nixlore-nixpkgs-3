From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nVidia prime results in missing symbols
Date: Fri, 15 May 2020 03:13:27 +0000
Message-ID: <87859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87859
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I try to run
```
$ LD_DEBUG=libs __NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia glxinfo
```

It fails apparently due to missing symbols:
```
(...)
      4645:     /nix/store/p83sv8s88ba6sys2k90i7qd4a5m56f39-nvidia-x11-440.82-5.4.39/lib/libnvidia-glcore.so.440.82: error: symbol lookup error: undefined symbol: ErrorF (fatal)
      4645:     /nix/store/9hy6c2hv8lcwc6clnc1p2jf09cs5q9dp-glibc-2.30/lib/libpthread.so.0: error: symbol lookup error: undefined symbol: pthread_setname_np, version GLIBC_2.2.5 (fatal)
(...)
```

**To Reproduce**
1. Enable nVidia prime
2. Set video drivers `services.xserver.videoDrivers = [ "modesetting" "nvidia" ]``
3. Add mesa to extraPackages to get iGPU acceleration `hardware.opengl.extraPackages = [ pkgs.mesa_drivers ];`

**Expected behavior**
Render offloading works

**Notify maintainers**
@baracoder 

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

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87859

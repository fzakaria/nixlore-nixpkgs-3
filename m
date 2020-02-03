From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building of nvidia driver fails with 'drm/drmP.h: No such file'
Date: Mon, 03 Feb 2020 23:06:39 +0000
Message-ID: <79189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79189
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `nvidia` driver fails to build with the following error:
```
In file included from /build/kernel/nvidia-drm/nvidia-drm-drv.c:27:
/build/kernel/nvidia-drm/nvidia-drm-fb.h:30:10: fatal error: drm/drmP.h: No such file or directory
   30 | #include <drm/drmP.h>
      |          ^~~~~~~~~~~~
compilation terminated.
```
Full Log: https://gist.github.com/jakubgs/dde8ad4031d7fad997a39a9bafb8f96e

**To Reproduce**
1. Use https://nixos.org/channels/nixpkgs-unstable
2. Try to build with `services.xserver.videoDrivers = [ "nvidia" ];`
3. See the failure due to `drm/drmP.h: No such file`

**Expected behavior**
It builds.

**Additional context**
Add any other context about the problem here.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.15, NixOS, 20.03pre210639.e59dcf8ccec (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre211190.a21c2fa3ea2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
nvidia-x11
services.xserver
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79189

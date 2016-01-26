From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] VDPAU and VA-API fixes, Mesa update
Date: Tue, 26 Jan 2016 01:46:35 +0000
Message-ID: <12616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12616
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes several changes in packages:
1. Both VA-API and VDPAU libraries now expect drivers in our `/run/opengl-driver{,-32}` directories.
2. VDPAU drivers now reside in their proper place of `/lib/vdpau` (that touches `mesa`, so that's a mass rebuild).

On the NixOS side, we now have `hardware.opengl.extraPackages{,32}` for adding extra packages to the drivers' directories. Old `services.xserver.vaapiDrivers` option is now removed in favor of them (marked as renamed, because types and expected inputs are identical).

Aside from cleanup that (2) gives us (less libraries in `LD_LIBRARY_PATH`), this allows user now to use `libvdpau-va-gl` (it isn't possible without `extraPackages`) and as a bonus, to add 32-bit VDPAU/VA-API libraries. As a probably unremarkable improvement, VA-API also should now work for SUID binaries.

As an example, this configuration:

```
hardware.opengl.extraPackages = with pkgs; [ vaapiIntel libvdpau-va-gl ];
hardware.opengl.extraPackages32 = with pkgs.pkgsi686Linux; [ vaapiIntel libvdpau-va-gl ];
```

Gives me working VA-API and VDPAU (via VA-API bridge) for Intel card for both 64-bit and 32-bit applications.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12616
base-commit: c0599fdd61cb350b890055801f9b6c8c21fe3b8c

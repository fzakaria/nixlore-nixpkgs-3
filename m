From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linux 4.14 breakage tracking issue
Date: Tue, 14 Nov 2017 00:42:22 +0000
Message-ID: <31640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31640
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the list of packages that broke after the switch to 4.14 (https://github.com/NixOS/nixpkgs/commit/bfe9c928c18583d3adfb5978a55b48c392649ef5), which was reverted back to 4.9 in eb85eb5c738701f7c2b0ce32250d09bf0ff00325. Probably the two legacy packages may be restricted to older kernels, and the others should be fixed.

- [x] linuxPackages_4_14.amdgpu-pro (see #31644)
- [x] linuxPackages_4_14.mwprocapture (ce8dea6, 7f473fa, 3c0c187)
- [x] linuxPackages_4_14.nvidia_x11 (2517cea04075fce96268431a03ec43324cb08859, see #31148)
- [x] linuxPackages_4_14.nvidia_x11_beta
- [x] linuxPackages_4_14.nvidia_x11_legacy304 (1e4d675c4e06eac4eb2880fd9710a98c549cb132, b9347167822d501f1da927120da197f32deb48fa)
- [x] linuxPackages_4_14.nvidia_x11_legacy340 (2dfbc5f8ed5b2ad6e6d46e66af15d89a2cb8a7df, 6aa3f54f8dde544a9020470f4500dcb3307ed100)
- [x] linuxPackages_4_14.openafsClient (#31694)
- [x] linuxPackages_4_14.virtualbox (e5c24abf3b7f12232b7d2ae08415537d54d75c91, see #31037)
- [x] linuxPackages_4_14.virtualboxGuestAdditions
- [x] ZFS test `nix-build nixos/tests/installer.nix -A zfsroot` after setting `linuxPackages = linuxPackages_4_14` in `all-packages.nix` (#32634, see #31615, #31729)
- [x] Intel Wireless 8260 and 8265 do not work (#31678)
- [ ] Intel Wireless 8260 loses connectivity to Linksys WRT54GL (802.11g) (https://github.com/NixOS/nixpkgs/pull/32645#issuecomment-351679937)
- [x] Intel 3D regressions (#31999)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31640

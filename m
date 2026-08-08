From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 86/86] nixos/doc/rl: announce /dev/kvm mode change
Date: Sat, 08 Aug 2026 19:59:35 +0000
Message-ID: <550583.patch.a88a2a4adc80@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/a88a2a4adc80a1a168af6bd256a9f657dc2460f3
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 2e9df80a8153..a1ab3d5f3ece 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -36,6 +36,8 @@
 
 - The `boot.loader.refind` module and the `refind` package have been removed because upstream rEFInd was unmaintained.
 
+- `systemd` default udev rules now sets the mode of `/dev/kvm` to `0660`, requiring membership in the `kvm` group to use KVM
+
 - The `hardware.xpad-noone` module and `linuxPackages.xpad-noone` package have been removed because upstream discontinued `xpad-noone` after `xone` stopped blacklisting the in-tree `xpad` driver. [`hardware.xone`](#opt-hardware.xone.enable) now uses the in-tree `xpad` driver instead.
 
 - `bridge-utils` has been removed. Replace calls to the deprecated `brctl` command with `ip` and `bridge` from `iproute2`.

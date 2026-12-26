From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/release-notes: note narrower access in hardware.keyboard.qmk
Date: Sat, 26 Dec 2026 17:53:38 +0000
Message-ID: <607710.patch.86ee027f4493@nixpkgs.nixlore.dev>
In-Reply-To: <607710@nixpkgs.nixlore.dev>
References: <607710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607710/commits/86ee027f4493cf0133d5f12fc69baa1cd2c910c4
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The qmk-udev-rules update stops opening every raw HID device. Tools for
other devices may have relied on that access.

Not-cherry-picked-because: the note goes into the 27.05 release notes on master
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 4a449c064c90..634839a201ab 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -308,6 +308,10 @@
   Newly created MUC rooms will no longer be publicly listed by default unless explicitly configured.
   Set `roomDefaultPublic = true;` on your MUC component(s) to restore the previous behavior.
 
+- `hardware.keyboard.qmk.enable` no longer gives users access to every raw HID device, because some of these devices carry key presses.
+  Only QMK-specific interfaces stay accessible.
+  If another configuration tool stops working with your device, add a rule for the device's configuration interface through [](#opt-services.udev.packages).
+
 - `stirling-pdf` has been updated to 3.1.0. The default server build retains
   built-in login and additional features, which include code under the
   [Stirling PDF User License](https://github.com/Stirling-Tools/Stirling-PDF/blob/v3.1.0/app/proprietary/LICENSE).

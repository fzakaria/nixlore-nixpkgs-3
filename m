From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/release-notes: note narrower access in hardware.keyboard.qmk
Date: Sat, 26 Dec 2026 14:40:02 +0000
Message-ID: <607658.patch.66e4ea5b497a@nixpkgs.nixlore.dev>
In-Reply-To: <607658@nixpkgs.nixlore.dev>
References: <607658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607658/commits/66e4ea5b497ad8eeef6f6f887e2b4c9715379c5a
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qmk-udev-rules stopped opening every raw HID device in
774adc9d13089aa1933c6cb4879589bc9f719812. Tools for other devices may
have relied on that access.
---
 nixos/doc/manual/release-notes/rl-2705.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 860a2a61c245..b1c13d30695a 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -64,6 +64,10 @@
   Newly created MUC rooms will no longer be publicly listed by default unless explicitly configured.
   Set `roomDefaultPublic = true;` on your MUC component(s) to restore the previous behavior.
 
+- `hardware.keyboard.qmk.enable` no longer gives users access to every raw HID device, because some of these devices carry key presses.
+  Only QMK-specific interfaces stay accessible.
+  If another configuration tool stops working with your device, add a rule for the device's configuration interface through [](#opt-services.udev.packages).
+
 - `hardware.keyboard.qmk.keychronSupport` no longer gives users access to every raw HID interface of Keychron devices, because some of these interfaces carry key presses.
   Only the configuration interfaces of known devices stay accessible through this option, currently those of the Keychron M5 8K mouse and the Ultra-Link 8K receiver.
   `hardware.keyboard.qmk.enable` still covers keyboards with a QMK configuration interface.

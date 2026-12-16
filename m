From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mautrix-whatsapp: use goolm, drop libolm support
Date: Wed, 16 Dec 2026 17:55:26 +0000
Message-ID: <603306.patch.41ee2c3e9f25@nixpkgs.nixlore.dev>
In-Reply-To: <603306@nixpkgs.nixlore.dev>
References: <603306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603306/commits/41ee2c3e9f250f118780a0708ff815b0422b2ccb
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md         |  2 ++
 pkgs/by-name/ma/mautrix-whatsapp/package.nix | 10 ----------
 2 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0325004f6add..486070536abb 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -70,6 +70,8 @@
   CLI interface has changed, and coverage files generated before may be rejected.
   See the [upstream changelog](https://github.com/gcovr/gcovr/blob/8.9/CHANGELOG.rst) for details.
 
+- `mautrix-whatsapp` has been updated to 26.12, which now builds with goolm by default, and the `withGoolm` argument was removed.
+
 - `gpaste` has been updated from 45.5 to [51.3](https://github.com/Keruspe/GPaste/blob/v51.3/NEWS).
   It is now a GTK 4 and libadwaita application, which drops the GTK 3 `libgpaste-gtk3` library, and its D-Bus interface moved to `org.gnome.GPaste3`, so third-party clients need updating.
   The GNOME Shell extension requires GNOME Shell 51.
diff --git a/pkgs/by-name/ma/mautrix-whatsapp/package.nix b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
index 6ae92a9bcf5f..f8e06b3b4c51 100644
--- a/pkgs/by-name/ma/mautrix-whatsapp/package.nix
+++ b/pkgs/by-name/ma/mautrix-whatsapp/package.nix
@@ -5,13 +5,6 @@
   fetchFromGitHub,
   testers,
   mautrix-whatsapp,
-  olm,
-  # This option enables the use of an experimental pure-Go implementation of
-  # the Olm protocol instead of libolm for end-to-end encryption. Using goolm
-  # is not recommended by the mautrix developers, but they are interested in
-  # people trying it out in non-production-critical environments and reporting
-  # any issues they run into.
-  withGoolm ? false,
 }:
 
 buildGoModule (finalAttrs: {
@@ -26,9 +19,6 @@ buildGoModule (finalAttrs: {
     hash = "sha256-9876F5g9mVCOjRGOjGDE73aDvyhf3BoPBFOnKpjor5M=";
   };
 
-  buildInputs = lib.optional (!withGoolm) olm;
-  tags = lib.optional (!withGoolm) "libolm";
-
   vendorHash = "sha256-wKhwwUMlRWqz2snzlfqp2EwabQuus3ZhHpzIf3g2Mes=";
 
   ldflags = [

From: =?utf-8?q?Rare=C8=99-Andrei_Bogdan?= <me@arbywrk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-firmware: pin WCN6855 amss version 3.6510.41
Date: Mon, 28 Dec 2026 20:40:11 +0000
Message-ID: <608652.patch.94983b88a3a8@nixpkgs.nixlore.dev>
In-Reply-To: <608652@nixpkgs.nixlore.dev>
References: <608652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608652/commits/94983b88a3a8b71f7c7bef109849637c5610d1d6
X-GitHub-Login: arbywrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new binary version (3.6510.45) introduces a regression preventing
the WCN6855 chip from initializing. Version 3.6510.41 works until
the issue is resolved.

upstream revert: https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1485

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/li/linux-firmware/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/li/linux-firmware/package.nix b/pkgs/by-name/li/linux-firmware/package.nix
index 26f9d86e363a..aa499fda31b3 100644
--- a/pkgs/by-name/li/linux-firmware/package.nix
+++ b/pkgs/by-name/li/linux-firmware/package.nix
@@ -2,6 +2,7 @@
   stdenvNoCC,
   fetchFromGitLab,
   fetchpatch,
+  fetchurl,
   lib,
   python3,
   rdfind,
@@ -20,6 +21,15 @@ let
       exit 1
     fi
   '';
+
+  # amss.bin for WCN6855 version 3.6510.45 has a regression
+  # which prevents the chip initialization.
+  # once the regression is solved this fix can be removed.
+  # upstream revert: https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1485
+  wcn6855Amss = fetchurl {
+    url = "https://gitlab.com/kernel-firmware/linux-firmware/-/raw/20261124/ath11k/WCN6855/hw2.0/amss.bin";
+    hash = "sha256-4Ssj3cS40tKhCmUaXW/c0A9g/K6ITSz12tF2JyEfzf0=";
+  };
 in
 stdenvNoCC.mkDerivation rec {
   pname = "linux-firmware";
@@ -36,6 +46,11 @@ stdenvNoCC.mkDerivation rec {
     patchShebangs .
   '';
 
+  postPatch = ''
+    cp ${wcn6855Amss} ath11k/WCN6855/hw2.0/amss.bin
+    substituteInPlace WHENCE --replace-fail "SILICONZ_LITE-3.6510.45" "SILICONZ_LITE-3.6510.41"
+  '';
+
   nativeBuildInputs = [
     gitStub
     python3

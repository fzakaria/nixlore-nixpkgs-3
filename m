From: "Reno Reckling" <exi@wthack.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmymoney: add test patch note
Date: Mon, 12 Sep 2016 14:59:30 +0000
Message-ID: <18539.patch.96bb13a43918@nixpkgs.nixlore.dev>
In-Reply-To: <18539@nixpkgs.nixlore.dev>
References: <18539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18539/commits/96bb13a439185c1d94f40c7dd43877345f99a3ea
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a note about when to remove the 32bit test fix patch.
---
 pkgs/applications/office/kmymoney/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/kmymoney/default.nix b/pkgs/applications/office/kmymoney/default.nix
index f375da175044..d1b6855b5948 100644
--- a/pkgs/applications/office/kmymoney/default.nix
+++ b/pkgs/applications/office/kmymoney/default.nix
@@ -4,6 +4,7 @@
 
 stdenv.mkDerivation rec {
   name = "kmymoney-${version}";
+  # If you bump this version to > 4.8.0, please remove the seqaccessmgrtest.patch. It will be no longer necessary.
   version = "4.8.0";
 
   src = fetchurl {

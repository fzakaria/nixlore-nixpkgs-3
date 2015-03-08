From: "Nikita Mikhailov" <nslqqq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add 'fixedWidthString' and 'fixedWidthNumber' formatting functions
Date: Sun, 08 Mar 2015 18:16:54 +0000
Message-ID: <6720.patch.63ae447a0fb3@nixpkgs.nixlore.dev>
In-Reply-To: <6720@nixpkgs.nixlore.dev>
References: <6720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6720/commits/63ae447a0fb30e0be364837ca0ceec6cfc12d252
X-GitHub-Login: nmikhailov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/lib/strings.nix b/lib/strings.nix
index 56d990de62da..39112407c570 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -208,4 +208,15 @@ rec {
   # standard GNU Autoconf scripts.
   enableFeature = enable: feat: "--${if enable then "enable" else "disable"}-${feat}";
 
+  # Create a fixed width string with additional prefix to match required width
+  fixedWidthString = width: filler: str:
+    let
+      strw = lib.stringLength str;
+      reqWidth = width - (lib.stringLength filler);
+    in
+      assert strw <= width;
+      if strw == width then str else filler + fixedWidthString reqWidth filler str;
+
+  # Format a number adding leading zeroes up to fixed width
+  fixedWidthNumber = width: n: fixedWidthString width "0" (toString n);
 }

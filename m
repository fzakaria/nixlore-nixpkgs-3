From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added gpl1. not sure if spdx should be in there, like gpl1Plus and gpl1. I left it out for now.
Date: Mon, 24 Nov 2014 05:03:24 +0000
Message-ID: <5103.patch.75078a719faf@nixpkgs.nixlore.dev>
In-Reply-To: <5103@nixpkgs.nixlore.dev>
References: <5103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5103/commits/75078a719fafd3a84218971a0faced71d2364a70
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 75a8149b7b92..6e3b3ac30b4f 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -134,6 +134,13 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
     fullName = "Unspecified free software license";
   };
 
+  gpl1 = {
+    shortName = "GPLv1";
+    fullName = "GNU General Public License version 1";
+    url = http://www.gnu.org/licenses/old-licenses/gpl-1.0.html;
+  };
+
+
   gpl1Plus = spdx {
     spdxId = "GPL-1.0+";
     fullName = "GNU General Public License v1.0 or later";

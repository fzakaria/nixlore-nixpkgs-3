From: "Sean Haugh" <seanphaugh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add MirOS license
Date: Wed, 12 Apr 2017 21:16:57 +0000
Message-ID: <24857.patch.e2abd55a3b4e@nixpkgs.nixlore.dev>
In-Reply-To: <24857@nixpkgs.nixlore.dev>
References: <24857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24857/commits/e2abd55a3b4e4b758f4397feeb344674cf114d1c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 4d4a3c1a9544..000a55224ea7 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -357,6 +357,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
     fullName = "Lucent Public License v1.02";
   };
 
+  miros = {
+    fullname = "MirOS License";
+    url = https://opensource.org/licenses/MirOS;
+  };
+
   # spdx.org does not (yet) differentiate between the X11 and Expat versions
   # for details see http://en.wikipedia.org/wiki/MIT_License#Various_versions
   mit = spdx {

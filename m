From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] lib/attrsets: add getAttrOr
Date: Fri, 10 Oct 2014 14:10:25 +0000
Message-ID: <4459.patch.153461728a28@nixpkgs.nixlore.dev>
In-Reply-To: <4459@nixpkgs.nixlore.dev>
References: <4459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4459/commits/153461728a28a1b78b12f1c249977d42a41ddc8f
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 3615328b1924..f98cb0176e60 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -12,6 +12,11 @@ with {
 rec {
   inherit (builtins) attrNames listToAttrs hasAttr isAttrs getAttr;
 
+  /* Return the specified attribute from a set if it exists, or the specified
+     default value if it does not. */
+  getAttrOr = attr: set: default:
+    if hasAttr attr set then getAttr attr set else default;
+
 
   /* Return an attribute from nested attribute sets.  For instance
      ["x" "y"] applied to some set e returns e.x.y, if it exists.  The

From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 91/92] make-derivation: avoid zipAttrsWith if the other attrset is empty
Date: Fri, 28 Aug 2026 20:55:57 +0000
Message-ID: <557507.patch.e80dce590970@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/e80dce590970936c329b750bd4d3abc2af0bb959
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 3ffc9ea91898..a107492eb444 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -850,10 +850,14 @@ let
                   inherit name;
                   value =
                     let
-                      raw = zipAttrsWith (_: concatLists) [
-                        attrsOutputChecks
-                        (makeOutputChecks (attrs.outputChecks.${name} or { }))
-                      ];
+                      raw =
+                        if attrs ? outputChecks.${name} then
+                          zipAttrsWith (_: concatLists) [
+                            attrsOutputChecks
+                            (makeOutputChecks attrs.outputChecks.${name})
+                          ]
+                        else
+                          attrsOutputChecks;
                     in
                     # separateDebugInfo = true will put all sorts of files in
                     # the debug output which could carry references, but

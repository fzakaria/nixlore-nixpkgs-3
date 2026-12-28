From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] openssh: fix CPE
Date: Mon, 28 Dec 2026 23:21:31 +0000
Message-ID: <608718.patch.c8becd00828a@nixpkgs.nixlore.dev>
In-Reply-To: <608718@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718/commits/c8becd00828ab06aa5dcb360c26e752cb6170ff3
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/tools/networking/openssh/common.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 1467c8a060cd..e5975b3e3db8 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -306,7 +306,12 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = extraMeta.maintainers or [ ];
     teams = [ lib.teams.security-review ];
     mainProgram = "ssh";
-    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "openbsd" finalAttrs.version;
+    identifiers.cpeParts = {
+      vendor = "openbsd";
+      product = "openssh";
+      version = lib.head (lib.splitString "p" finalAttrs.version);
+      update = "p${lib.last (lib.splitString "p" finalAttrs.version)}";
+    };
   }
   // extraMeta;
 })

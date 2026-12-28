From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openssh: fix CPE
Date: Mon, 28 Dec 2026 19:56:32 +0000
Message-ID: <608634.patch.309e62b3c806@nixpkgs.nixlore.dev>
In-Reply-To: <608634@nixpkgs.nixlore.dev>
References: <608634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608634/commits/309e62b3c806cdd0ed7944f63d880714476ac8ed
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/tools/networking/openssh/common.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 20f6051e9b03..2fe24e21d8e3 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -311,7 +311,12 @@ stdenv.mkDerivation (finalAttrs: {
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

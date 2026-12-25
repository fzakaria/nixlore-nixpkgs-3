From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnustep-base: fix build for Clang 23
Date: Fri, 25 Dec 2026 14:27:50 +0000
Message-ID: <607236.patch.58bb696fd723@nixpkgs.nixlore.dev>
In-Reply-To: <607236@nixpkgs.nixlore.dev>
References: <607236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607236/commits/58bb696fd723fa59d82e6522e8532e5b887a17a7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-base/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/gn/gnustep-base/package.nix b/pkgs/by-name/gn/gnustep-base/package.nix
index d8dcfc83ff9f..0a4cef7b5108 100644
--- a/pkgs/by-name/gn/gnustep-base/package.nix
+++ b/pkgs/by-name/gn/gnustep-base/package.nix
@@ -91,6 +91,16 @@ clangStdenv.mkDerivation (finalAttrs: {
       excludes = [ "ChangeLog" ];
       hash = "sha256-r0qpxjpEM6y+F/gju6JhpDNxnFJNHFG/mt3NmC1hWrs=";
     })
+    # https://github.com/gnustep/libs-base/issues/589
+    (fetchpatch {
+      url = "https://github.com/gnustep/libs-base/commit/bace6f54fd5fb882cb3adc79c87cc82d5c6d9c70.patch";
+      hash = "sha256-+dYOpMulyB2A4O2yILrE0EhrerEmhmN1jY4xwgdxcYo=";
+    })
+    # https://github.com/gnustep/libs-base/issues/809
+    (fetchpatch {
+      url = "https://github.com/gnustep/libs-base/commit/4a61eee44f537e5f83f68d447c29a6e5b6e40fdc.patch";
+      hash = "sha256-f3v4JxHnUnIoyfecXx4B051OKyWXLLpHrUZbP9N4WYI=";
+    })
   ];
 
   postInstall = ''

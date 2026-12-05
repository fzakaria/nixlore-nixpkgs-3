From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/68] rPackages.dicomr: fix build
Date: Sat, 05 Dec 2026 20:29:10 +0000
Message-ID: <598093.patch.cc0a191fdca2@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093/commits/cc0a191fdca2cc11ab7b0fee71916ae2ce9a8fde
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205202910.hahDzqHJ6IzXoGaGHoBKxJXJzkzJz5WCilMXYKzhALY@z>

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5f47ea1adec0..a883678caaf2 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1557,6 +1557,10 @@ let
       zlib
     ];
     devEMF = [ pkgs.zlib ];
+    dicomr = with pkgs; [
+      libjpeg
+      zlib
+    ];
     diffHic = with pkgs; [
       xz
       bzip2

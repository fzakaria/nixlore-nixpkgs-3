From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] manual: make epub a build product on hydra
Date: Tue, 05 Jun 2018 06:54:32 +0000
Message-ID: <41475.patch.e34811f75e89@nixpkgs.nixlore.dev>
In-Reply-To: <41475@nixpkgs.nixlore.dev>
References: <41475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41475/commits/e34811f75e895ceb719bb4d2bf76f7d3d3101bcc
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/doc/default.nix b/doc/default.nix
index 0d95d3f04573..f99aaff5f8a6 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -44,5 +44,6 @@ pkgs.stdenv.mkDerivation {
 
     mkdir -p $out/nix-support/
     echo "doc manual $dest manual.html" >> $out/nix-support/hydra-build-products
+    echo "doc manual $dest nixpkgs-manual.epub" >> $out/nix-support/hydra-build-products
   '';
 }

From: "Marica Odagaki" <ento.entotto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aws-vault: pass the app version to the linker
Date: Tue, 11 Sep 2018 01:04:08 +0000
Message-ID: <46503.patch.962712524eba@nixpkgs.nixlore.dev>
In-Reply-To: <46503@nixpkgs.nixlore.dev>
References: <46503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46503/commits/962712524eba87ab3993e2095a8387b1b8ee7b72
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, "aws-vault --version" just outputs "dev"
---
 pkgs/tools/admin/aws-vault/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/admin/aws-vault/default.nix b/pkgs/tools/admin/aws-vault/default.nix
index 6e0bf2d147a3..71360f8030c5 100644
--- a/pkgs/tools/admin/aws-vault/default.nix
+++ b/pkgs/tools/admin/aws-vault/default.nix
@@ -13,6 +13,12 @@ buildGoPackage rec {
     sha256 = "0cwzvw1rcvg7y3m8dahr9r05s4i9apnfw5xhiaf0rlkdh3vy33wp";
   };
 
+  # set the version. see: aws-vault's Makefile
+  buildFlagsArray = ''
+    -ldflags=
+    -X main.Version=v${version}
+  '';
+
   meta = with lib; {
     description = "A vault for securely storing and accessing AWS credentials in development environments";
     homepage = "https://github.com/99designs/aws-vault";

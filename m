From: =?utf-8?q?Lengyel_Bal=C3=A1zs?= <ikervagyok@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] packagekit: disable nix-backend
Date: Wed, 14 Dec 2016 18:55:57 +0000
Message-ID: <21157.patch.f1f40040f09f@nixpkgs.nixlore.dev>
In-Reply-To: <21157@nixpkgs.nixlore.dev>
References: <21157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21157/commits/f1f40040f09fca17f8fed6efc52278901d7664fc
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packagekit fails to build on my machines, as long as it's nix-backend is enabled
---
 pkgs/tools/package-management/packagekit/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/packagekit/default.nix b/pkgs/tools/package-management/packagekit/default.nix
index 68d13f7f17fa..4f4741852e42 100644
--- a/pkgs/tools/package-management/packagekit/default.nix
+++ b/pkgs/tools/package-management/packagekit/default.nix
@@ -28,7 +28,8 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--enable-systemd"
-    "--enable-nix"
+# TODO: enable nix-backend again
+#   "--enable-nix"
     "--disable-dummy"
     "--disable-cron"
     "--disable-introspection"

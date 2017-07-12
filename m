From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] undaemonize: simplify installPhase
Date: Wed, 12 Jul 2017 10:42:49 +0000
Message-ID: <27325.patch.4a86fdd8a6ab@nixpkgs.nixlore.dev>
In-Reply-To: <27325@nixpkgs.nixlore.dev>
References: <27325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27325/commits/4a86fdd8a6ab7bcb913de8df603588377f84d92a
X-GitHub-Login: canndrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/undaemonize/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/system/undaemonize/default.nix b/pkgs/tools/system/undaemonize/default.nix
index 292824753220..e82ee18b8314 100644
--- a/pkgs/tools/system/undaemonize/default.nix
+++ b/pkgs/tools/system/undaemonize/default.nix
@@ -9,8 +9,7 @@ stdenv.mkDerivation {
     sha256 = "1fkrgj3xfhj820qagh5p0rabl8z2hpad6yp984v92h9pgbfwxs33";
   };
   installPhase = ''
-    mkdir -p $out/bin
-    cp undaemonize $out/bin/
+    install -D undaemonize $out/bin/undaemonize
   '';
   meta = {
     description = "Tiny helper utility to force programs which insist on daemonizing themselves to run in the foreground";

From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] tcltls: Add missing meta attributes.
Date: Sun, 09 Sep 2012 05:39:29 +0000
Message-ID: <127.patch.4f1b8117f33d@nixpkgs.nixlore.dev>
In-Reply-To: <127@nixpkgs.nixlore.dev>
References: <127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127/commits/4f1b8117f33de8de4291293cdb0adb7ababd0fae
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/tcltls/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/tcltls/default.nix b/pkgs/development/libraries/tcltls/default.nix
index 3f984c377dd1..278fed375145 100644
--- a/pkgs/development/libraries/tcltls/default.nix
+++ b/pkgs/development/libraries/tcltls/default.nix
@@ -22,4 +22,10 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ tcl openssl ];
+
+  meta = {
+    homepage = "http://tls.sourceforge.net/";
+    description = "An OpenSSL / RSA-bsafe Tcl extension";
+    license = stdenv.lib.licenses.tcltk;
+  };
 }

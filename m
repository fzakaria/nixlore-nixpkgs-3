From: =?utf-8?q?Carles_Pag=C3=A8s?= <cpages@aqsense.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add missing meta info to qpid-cpp.
Date: Mon, 28 Oct 2013 13:22:59 +0000
Message-ID: <1134.patch.83deaf4e8713@nixpkgs.nixlore.dev>
In-Reply-To: <1134@nixpkgs.nixlore.dev>
References: <1134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1134/commits/83deaf4e8713b69aceeecc823bc75e28e73bdb5a
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/amqp/qpid-cpp/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/amqp/qpid-cpp/default.nix b/pkgs/servers/amqp/qpid-cpp/default.nix
index a9ae5064df5d..423cb30f66aa 100644
--- a/pkgs/servers/amqp/qpid-cpp/default.nix
+++ b/pkgs/servers/amqp/qpid-cpp/default.nix
@@ -28,5 +28,8 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = http://qpid.apache.org;
     description = "An AMQP message broker and a C++ messaging API";
+    license = stdenv.lib.licenses.asl20;
+    platforms = stdenv.lib.platforms.linux;
+    maintainers = [ stdenv.lib.maintainers.page ];
   };
 }

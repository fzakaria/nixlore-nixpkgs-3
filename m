From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] sslscan: fix darwin build
Date: Sun, 28 Aug 2016 19:42:46 +0000
Message-ID: <18063.patch.084c3f041d7e@nixpkgs.nixlore.dev>
In-Reply-To: <18063@nixpkgs.nixlore.dev>
References: <18063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18063/commits/084c3f041d7e9f54b441d13f717d3056f3bbfd68
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/sslscan/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/security/sslscan/default.nix b/pkgs/tools/security/sslscan/default.nix
index f6777a0e979f..df74bec83dd1 100644
--- a/pkgs/tools/security/sslscan/default.nix
+++ b/pkgs/tools/security/sslscan/default.nix
@@ -15,6 +15,14 @@ stdenv.mkDerivation rec {
     "PREFIX=$(out)"
   ];
 
+  patches = [
+    # this patch can be removed after post-1.11.7 release
+    (fetchurl {
+      url = "https://github.com/rbsec/sslscan/commit/b076e67819ebe69d1bd34c66a7000630d27791d7.patch";
+      sha256 = "08cszm9hh3ljxm7m66l7lqdpiarb55bsbwdan3by6dy5l843yhgz";
+    })
+  ];
+
   meta = with stdenv.lib; {
     description = "Tests SSL/TLS services and discover supported cipher suites";
     homepage = https://github.com/rbsec/sslscan;

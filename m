From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] groonga: 6.0.8 -> 6.0.9
Date: Thu, 29 Sep 2016 09:34:38 +0000
Message-ID: <19072.patch.4a542031b225@nixpkgs.nixlore.dev>
In-Reply-To: <19072@nixpkgs.nixlore.dev>
References: <19072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19072/commits/4a542031b22586452d36edbbbd56c92a61ec0c2c
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/groonga/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/search/groonga/default.nix b/pkgs/servers/search/groonga/default.nix
index 7025ddbc12bf..8587134ad39a 100644
--- a/pkgs/servers/search/groonga/default.nix
+++ b/pkgs/servers/search/groonga/default.nix
@@ -7,11 +7,11 @@
 stdenv.mkDerivation rec {
 
   name    = "groonga-${version}";
-  version = "6.0.8";
+  version = "6.0.9";
 
   src = fetchurl {
     url    = "http://packages.groonga.org/source/groonga/${name}.tar.gz";
-    sha256 = "05mp6zkavxj87nbx0jr48rpjjcf7fzdczxa93sxp4zq2dsnn5s5r";
+    sha256 = "1n7kf25yimgy9wy04hv5qvp4rzdzdr0ar92lhwms812qkhp3i4mq";
   };
 
   buildInputs = with stdenv.lib; [ pkgconfig mecab kytea libedit ] ++
@@ -24,6 +24,10 @@ stdenv.mkDerivation rec {
     ${optionalString lz4Support "--with-lz4"}
   '';
 
+  doInstallCheck = true;
+
+  installCheckPhase = "$out/bin/groonga --version";
+
   meta = with stdenv.lib; {
     homepage = http://groonga.org/;
     description = "An open-source fulltext search engine and column store";

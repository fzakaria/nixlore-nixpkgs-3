From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] oraclejdk9: mark as insecure (EOL)
Date: Tue, 05 Jun 2018 11:49:33 +0000
Message-ID: <41482.patch.0c4cadfc2839@nixpkgs.nixlore.dev>
In-Reply-To: <41482@nixpkgs.nixlore.dev>
References: <41482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41482/commits/0c4cadfc2839c2a80fd6100981131cd2a4708832
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/oraclejdk/jdk9-linux.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/oraclejdk/jdk9-linux.nix b/pkgs/development/compilers/oraclejdk/jdk9-linux.nix
index 87f2e49b4431..bacbe268a85e 100644
--- a/pkgs/development/compilers/oraclejdk/jdk9-linux.nix
+++ b/pkgs/development/compilers/oraclejdk/jdk9-linux.nix
@@ -153,6 +153,9 @@ let result = stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     license = licenses.unfree;
     platforms = [ "x86_64-linux" ]; # some inherit jre.meta.platforms
+    knownVulnerabilities = [
+      "Oracle Java 9 will not receive public updates as of March 2018. Use version 8 or 10 instead."
+    ];
   };
 
 }; in result

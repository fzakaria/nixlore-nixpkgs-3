From: "Moritz Kiefer" <moritz.kiefer@purelyfunctional.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add meta attribute to openjdk8
Date: Sun, 18 Jan 2015 21:17:53 +0000
Message-ID: <5833.patch.46d59c325171@nixpkgs.nixlore.dev>
In-Reply-To: <5833@nixpkgs.nixlore.dev>
References: <5833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5833/commits/46d59c325171894e9696b0f40b031674e77d708d
X-GitHub-Login: cocreature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/openjdk8.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/openjdk/openjdk8.nix b/pkgs/development/compilers/openjdk/openjdk8.nix
index 616230cbc2b7..5a50322577a0 100644
--- a/pkgs/development/compilers/openjdk/openjdk8.nix
+++ b/pkgs/development/compilers/openjdk/openjdk8.nix
@@ -128,4 +128,12 @@ stdenv.mkDerivation {
     ln -s $out/lib/openjdk/bin $out/bin
     ln -s $jre/lib/openjdk/jre/bin $jre/bin
   '';
+
+  meta = {
+    homepage = http://openjdk.java.net/;
+    license = stdenv.lib.licenses.gpl2;
+    description = "The open-source Java Development Kit";
+    platforms = stdenv.lib.platforms.linux;
+  };
+
 }

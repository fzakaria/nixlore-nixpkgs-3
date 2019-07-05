From: "Marek Mahut" <marek.mahut@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] soundtouch: CVE-2018-1000223
Date: Fri, 05 Jul 2019 20:41:01 +0000
Message-ID: <64354.patch.6e9022c5f6ff@nixpkgs.nixlore.dev>
In-Reply-To: <64354@nixpkgs.nixlore.dev>
References: <64354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64354/commits/6e9022c5f6ff9088469256724dec20fe427e55c9
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/soundtouch/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/soundtouch/default.nix b/pkgs/development/libraries/soundtouch/default.nix
index 95a97f30b6e6..2e2761132c1a 100644
--- a/pkgs/development/libraries/soundtouch/default.nix
+++ b/pkgs/development/libraries/soundtouch/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, autoconf, automake, libtool}:
+{stdenv, fetchurl, autoconf, automake, libtool, fetchpatch}:
 
 stdenv.mkDerivation rec {
   pName = "soundtouch";
@@ -8,6 +8,14 @@ stdenv.mkDerivation rec {
     sha256 = "09cxr02mfyj2bg731bj0i9hh565x8l9p91aclxs8wpqv8b8zf96j";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://gitlab.com/soundtouch/soundtouch/commit/9e02d9b04fda6c1f44336ff00bb5af1e2ffc039e.patch";
+      name = "CVE-2018-1000223.patch";
+      sha256 = "1ji8xrc3qyp9jdycrdv9bwpfpgw63nnd7xwl32sjwbf8v80xpdkp";
+    })
+  ];
+
   buildInputs = [ autoconf automake libtool ];
 
   preConfigure = "./bootstrap";

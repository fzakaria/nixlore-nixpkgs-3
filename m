From: "JC Brand" <jc@opkode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sabnzbd: 0.7.17 -> 0.7.20
Date: Sun, 13 Dec 2015 14:59:00 +0000
Message-ID: <11678.patch.5482aa908405@nixpkgs.nixlore.dev>
In-Reply-To: <11678@nixpkgs.nixlore.dev>
References: <11678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11678/commits/5482aa908405dc91867fa6e49eb2eda5c158de52
X-GitHub-Login: jcbrand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sabnzbd/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sabnzbd/default.nix b/pkgs/servers/sabnzbd/default.nix
index 09c0de9c74f1..952d3b1196f2 100644
--- a/pkgs/servers/sabnzbd/default.nix
+++ b/pkgs/servers/sabnzbd/default.nix
@@ -1,11 +1,12 @@
 {stdenv, fetchurl, python, pythonPackages, cheetahTemplate, makeWrapper, par2cmdline, unzip, unrar}:
 
 stdenv.mkDerivation rec {
-  name = "sabnzbd-0.7.17";
+  version = "0.7.20";
+  name = "sabnzbd-${version}";
   
   src = fetchurl {
-    url = mirror://sourceforge/sabnzbdplus/SABnzbd-0.7.17-src.tar.gz;
-    sha256 = "02gbh3q3qnbwy4xn1hw4i4fyw4j5nkrqy4ak46mxwqgip9ym20d5";
+    url = "mirror://sourceforge/sabnzbdplus/SABnzbd-${version}-src.tar.gz";
+    sha256 = "0hl7mwgyvm4d68346s7vlv0qlibfh2p2idpyzpjfvk8f79hs9cr0";
   };
 
   buildInputs = [makeWrapper python sqlite3 cheetahTemplate];

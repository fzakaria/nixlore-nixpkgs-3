From: "Eshin Kunishima" <ek@esh.ink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] arp-scan: add missing dependency
Date: Thu, 07 Dec 2017 11:21:46 +0000
Message-ID: <32408.patch.a794c75bb27f@nixpkgs.nixlore.dev>
In-Reply-To: <32408@nixpkgs.nixlore.dev>
References: <32408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32408/commits/a794c75bb27f7dae57792ede57d4bdd6e2e552fa
X-GitHub-Login: mikoim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/arp-scan/default.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/arp-scan/default.nix b/pkgs/tools/misc/arp-scan/default.nix
index cf29bd3c12fa..e1068c248b34 100644
--- a/pkgs/tools/misc/arp-scan/default.nix
+++ b/pkgs/tools/misc/arp-scan/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, autoreconfHook, libpcap }:
+{ stdenv, fetchFromGitHub, autoreconfHook, libpcap, makeWrapper, perlPackages }:
 
 stdenv.mkDerivation rec {
   name = "arp-scan-${version}";
@@ -11,8 +11,21 @@ stdenv.mkDerivation rec {
     sha256 = "15zpfdybk2kh98shqs8qqd0f9nyi2ch2wcyv729rfj7yp0hif5mb";
   };
 
+  perlModules = with perlPackages; [
+    HTTPDate
+    HTTPMessage
+    LWPUserAgent
+    URI
+  ];
+
   nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [ libpcap ];
+  buildInputs = [ libpcap makeWrapper ];
+
+  postInstall = ''
+    for name in get-{oui,iab}; do
+      wrapProgram "$out/bin/$name" --set PERL5LIB "${stdenv.lib.makePerlPath perlModules }"
+    done;
+  '';
 
   meta = with stdenv.lib; {
     description = "ARP scanning and fingerprinting tool";

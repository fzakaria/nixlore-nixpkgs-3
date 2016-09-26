From: "guaraqe" <guaraqe@openmailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buku: 1.9 -> 2.4
Date: Mon, 26 Sep 2016 01:21:29 +0000
Message-ID: <18964.patch.571d51387ce1@nixpkgs.nixlore.dev>
In-Reply-To: <18964@nixpkgs.nixlore.dev>
References: <18964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18964/commits/571d51387ce1fe7647a4251c1d59419d2a61b6a2
X-GitHub-Login: guaraqe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/buku/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/buku/default.nix b/pkgs/applications/misc/buku/default.nix
index 79b4e787eaaa..8fb4af6d53e5 100644
--- a/pkgs/applications/misc/buku/default.nix
+++ b/pkgs/applications/misc/buku/default.nix
@@ -1,19 +1,21 @@
 { stdenv, pythonPackages, fetchFromGitHub,
-  encryptionSupport ? false
 }:
 
 pythonPackages.buildPythonApplication rec {
-  version = "1.9";
+  version = "2.4";
   name = "buku-${version}";
 
   src = fetchFromGitHub {
     owner = "jarun";
     repo = "buku";
-    rev = "e99844876d0d871df80770b1bd76c161276116eb";
-    sha256 = "1qwkff61gdjd6w337a5ipfiybzqdwkxdyfa1l4zzm9dj7lsklgq2";
+    rev = "v${version}";
+    sha256 = "0rmvlpp1pzzgn1hf87ksigj9kp60gfwkvxymb4wiz7dqa57b1q0n";
   };
 
-  buildInputs = stdenv.lib.optional encryptionSupport pythonPackages.pycrypto;
+  buildInputs = [
+    pythonPackages.cryptography
+    pythonPackages.beautifulsoup4
+  ];
 
   phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
 

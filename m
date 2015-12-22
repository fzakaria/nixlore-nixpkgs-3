From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python audiotools: 2.22 -> 3.1.1
Date: Tue, 22 Dec 2015 14:12:46 +0000
Message-ID: <11880.patch.47f7cbb5bf7b@nixpkgs.nixlore.dev>
In-Reply-To: <11880@nixpkgs.nixlore.dev>
References: <11880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11880/commits/47f7cbb5bf7b0ef30f2b815592a22a653d100f19
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 45b8aec62fd7..7f13e91bfb1c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -863,13 +863,12 @@ in modules // {
   };
 
   audiotools = buildPythonPackage rec {
-    name = "audiotools-2.22";
-
-    disabled = isPy3k;
+    name = "audiotools-${version}";
+    version = "3.1.1";
 
     src = pkgs.fetchurl {
-      url = "mirror://sourceforge/audiotools/${name}.tar.gz";
-      sha256 = "1c52pggsbxdbj8h92njf4h0jgfndh4yv58ad723pidys47nw1y71";
+      url = "https://github.com/tuffy/python-audio-tools/archive/v${version}.tar.gz";
+      sha256 = "0ymlxvqkqhzk4q088qwir3dq0zgwqlrrdfnq7f0iq97g05qshm2c";
     };
 
     meta = {

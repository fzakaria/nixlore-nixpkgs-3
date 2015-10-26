From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python futures: 3.0.2 -> 3.0.3
Date: Mon, 26 Oct 2015 16:16:14 +0000
Message-ID: <10627.patch.ce997e4b9952@nixpkgs.nixlore.dev>
In-Reply-To: <10627@nixpkgs.nixlore.dev>
References: <10627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10627/commits/ce997e4b99529cdb62fed793af7a7a385a77a402
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabled for Python 3
---
 pkgs/top-level/python-packages.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2b463bf5a6e7..09a33d8cb836 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6633,11 +6633,12 @@ let
   };
 
   futures = buildPythonPackage rec {
-    name = "futures-3.0.2";
+    name = "futures-${version}";
+    version = "3.0.3";
 
     src = pkgs.fetchurl {
       url = "https://pypi.python.org/packages/source/f/futures/${name}.tar.gz";
-      md5 = "42aaf1e4de48d6e871d77dc1f9d96d5a";
+      sha256 = "2fe2342bb4fe8b8e217f0d21b5921cbe5408bf966d9f92025e707e881b198bed";
     };
 
     meta = with pkgs.stdenv.lib; {
@@ -6646,6 +6647,7 @@ let
       license = licenses.bsd2;
       maintainers = with maintainers; [ garbas ];
     };
+    disabled = isPy3k;
   };
 
   gcovr = buildPythonPackage rec {

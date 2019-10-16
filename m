From: =?utf-8?q?David_P=C3=A4tzel?= <david.paetzel@informatik.uni-augsburg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.pyside: inherit mesa from pkgs
Date: Wed, 16 Oct 2019 17:52:00 +0000
Message-ID: <71244.patch.63a3a75ccd6e@nixpkgs.nixlore.dev>
In-Reply-To: <71244@nixpkgs.nixlore.dev>
References: <71244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71244/commits/63a3a75ccd6eb30f5a096ad3aa137be555fa5dff
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e0acd33599e4..efcd2f9aa14d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1037,7 +1037,9 @@ in {
 
   pyschedule = callPackage ../development/python-modules/pyschedule { };
 
-  pyside = callPackage ../development/python-modules/pyside { };
+  pyside = callPackage ../development/python-modules/pyside {
+    inherit (pkgs) mesa;
+  };
 
   pysideShiboken = callPackage ../development/python-modules/pyside/shiboken.nix {
     inherit (pkgs) libxml2 libxslt; # Do not need the Python bindings.

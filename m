From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.pywatchman: 1.3.0 -> 1.4.1
Date: Wed, 29 Aug 2018 06:50:07 +0000
Message-ID: <45732.patch.0e5a184980dd@nixpkgs.nixlore.dev>
In-Reply-To: <45732@nixpkgs.nixlore.dev>
References: <45732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45732/commits/0e5a184980dd5baff189df4ce6fa305331029ecf
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ba335146ce3..27acc3d71210 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4431,17 +4431,15 @@ in {
 
   pywatchman = buildPythonPackage rec {
     name = "pywatchman-${version}";
-    version = "1.3.0";
+    version = "1.4.1";
     src = pkgs.fetchurl {
       url = "mirror://pypi/p/pywatchman/pywatchman-${version}.tar.gz";
-      sha256 = "c3d5be183b5b04f6ad575fc71b06dd196185dea1558d9f4d0598ba9beaab8245";
+      sha256 = "1yf2gm20wc3djpb5larxii3l55xxby0il2ns3q0v1byyfnr7w16h";
     };
     postPatch = ''
       substituteInPlace pywatchman/__init__.py \
         --replace "'watchman'" "'${pkgs.watchman}/bin/watchman'"
     '';
-    # SyntaxError
-    disabled = isPy3k;
     # No tests in archive
     doCheck = false;
 

From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mpl fixup
Date: Tue, 25 Oct 2016 20:36:50 +0000
Message-ID: <19870.patch.f4e2fd483251@nixpkgs.nixlore.dev>
In-Reply-To: <19870@nixpkgs.nixlore.dev>
References: <19870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19870/commits/f4e2fd4832513e63845d47c0ea9f5eea36210d0f
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/matplotlib/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index 9cf52ee3625e..aa83d8a8300f 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -76,9 +76,12 @@ buildPythonPackage rec {
     sed -i 's/test_invisible_Line_rendering/noop/' lib/matplotlib/tests/test_lines.py
   '';
 
+  # Move tests in separate output
   postFixup = ''
     mkdir -p $tests/${python.sitePackages}/matplotlib/tests
     mv $out/${python.sitePackages}/matplotlib/tests $tests/${python.sitePackages}/matplotlib/
+    mkdir -p $tests/nix-support
+    echo $out > $tests/nix-support/propagated-native-build-inputs
   '';
 
   outputs = [ "out" "tests" ];

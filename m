From: "Burke Libbey" <burke@libbey.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] itstool: fix double-shebang issue on macOS
Date: Sun, 05 Apr 2020 10:28:03 +0000
Message-ID: <84334.patch.6e14cf0e620f@nixpkgs.nixlore.dev>
In-Reply-To: <84334@nixpkgs.nixlore.dev>
References: <84334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84334/commits/6e14cf0e620f49510680b106cba1ebdee98bd3be
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9761d5ac9fa3016c4a6ff734f0d2e652a447c11c)
---
 .../development/tools/misc/itstool/default.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/itstool/default.nix b/pkgs/development/tools/misc/itstool/default.nix
index a5c3623b699c..6ad76b1dfcd0 100644
--- a/pkgs/development/tools/misc/itstool/default.nix
+++ b/pkgs/development/tools/misc/itstool/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, python3 }:
+{ stdenv, lib, fetchurl, python3 }:
 
 stdenv.mkDerivation rec {
   name = "itstool-2.0.6";
@@ -10,6 +10,22 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ (python3.withPackages(ps: with ps; [ libxml2 ])) ];
 
+  # bin/itstool's shebang is "#!${python3.withPackages(...)/bin/python} -s"
+  # withPackages' shebang is "#!#{bash}/bin/bash -e
+  #
+  # macOS won't allow the target of a shebang to be an interpreted script,
+  # causing bin/itstool to get interpreted as bash.
+  #
+  # By prefixing /usr/bin/env to the shebang, we have env fork/exec the python
+  # wrapper, which is perfectly happy to execute an interpreted script.
+  #
+  # However, we don't want to do this on Linux, which only allows one argument
+  # in a shebang.
+  postFixup = lib.optionalString stdenv.isDarwin ''
+    substituteInPlace $out/bin/itstool \
+      --replace "#!/" "#!/usr/bin/env /"
+  '';
+
   meta = {
     homepage = http://itstool.org/;
     description = "XML to PO and back again";

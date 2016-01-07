From: "Allen Nelson" <anelson@narrativescience.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] replace impure /usr/bin/python with store path
Date: Thu, 07 Jan 2016 22:12:22 +0000
Message-ID: <12217.patch.df4a853b3132@nixpkgs.nixlore.dev>
In-Reply-To: <12217@nixpkgs.nixlore.dev>
References: <12217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12217/commits/df4a853b3132fad4e77cbfc6ac0adc74d87b89ed
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 662ff4d83860..833911899f8e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -592,10 +592,14 @@ in modules // {
       sed -i "s,/usr/,$out," lib/ansible/constants.py
     '';
 
+    postInstall = ''
+      find $out/${python.sitePackages}/ansible -type f -name '*.py' -print0 \
+        | xargs -0 sed -i "s|/usr/bin/python|/usr/bin/env python|"
+    '';
+
     doCheck = false;
     dontStrip = true;
     dontPatchELF = true;
-    dontPatchShebangs = true;
     windowsSupport = true;
 
     propagatedBuildInputs = with self; [
@@ -624,6 +628,11 @@ in modules // {
       sed -i "s,/usr/,$out," lib/ansible/constants.py
     '';
 
+    postInstall = ''
+      find $out/${python.sitePackages}/ansible -type f -name '*.py' -print0 \
+        | xargs -0 sed -i "s|/usr/bin/python|/usr/bin/env python|"
+    '';
+
     doCheck = false;
     dontStrip = true;
     dontPatchELF = true;

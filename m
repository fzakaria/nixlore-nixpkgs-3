From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] pythonPackages: fix pyutil on pypy platform
Date: Thu, 28 May 2015 18:01:20 +0000
Message-ID: <8043.patch.2a0d18069391@nixpkgs.nixlore.dev>
In-Reply-To: <8043@nixpkgs.nixlore.dev>
References: <8043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8043/commits/2a0d18069391dfb28380f1da658442993f1eeae3
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c01205ef7a9b..28579b1b2400 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11567,6 +11567,10 @@ let
     # package, apparently some kind of plugin.
     doCheck = false;
 
+    prePatch = optionalString isPyPy ''
+      grep -rl 'utf-8-with-signature-unix' ./ | xargs sed -i -e "s|utf-8-with-signature-unix|utf-8|g"
+    '';
+
     meta = {
       description = "Pyutil, a collection of mature utilities for Python programmers";
 

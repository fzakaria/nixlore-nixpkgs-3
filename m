From: "rnhmjoj" <micheleguerinirocco@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] pythonPackages.keepkey: fix impossible constraint
Date: Tue, 30 May 2017 18:10:23 +0000
Message-ID: <26251.patch.b2a8b7df5922@nixpkgs.nixlore.dev>
In-Reply-To: <26251@nixpkgs.nixlore.dev>
References: <26251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26251/commits/b2a8b7df59225edadb64e5376a4517ef44b34400
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3f427c604cfb..163c83dfa7a2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -29674,6 +29674,11 @@ EOF
     # There are no actual tests: "ImportError: No module named tests"
     doCheck = false;
 
+    # remove impossible dependency constraint
+    postPatch = ''
+      sed -i -e 's/hidapi==/hidapi>=/' setup.py
+    '';
+
     meta = {
       description = "KeepKey Python client";
       homepage = https://github.com/keepkey/python-keepkey;

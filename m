From: "=" <anothersms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] MDP: init at 0.1.0
Date: Fri, 22 Apr 2016 22:38:39 +0000
Message-ID: <14905.patch.f1e16b437fcb@nixpkgs.nixlore.dev>
In-Reply-To: <14905@nixpkgs.nixlore.dev>
References: <14905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14905/commits/f1e16b437fcb84cac49ad6c0f6334a6dad39ff09
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 877b12dcf1bc..08720c93c2c7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3931,6 +3931,27 @@ in modules // {
     };
   };
 
+  MDP = buildPythonPackage rec {
+    version = "0.1.0";
+    name = "MDP-${version}";
+
+    src = pkgs.fetchurl {
+      url = https://pypi.python.org/packages/source/M/MDP/MDP-3.5.tar.gz;
+      sha256 = "0aw1zxmyvx6gfmmnixbqmdaah28jl7rmqkzhxv53091asc23iw9k";
+    };
+
+    propagatedBuildInputs = with self; [ future numpy ];
+
+    doCheck = false;
+
+    meta = {
+      description = "Library for building complex data processing software by combining widely used machine learning algorithms";
+      homepage = http://mdp-toolkit.sourceforge.net;
+      license = licenses.bsd3;
+      maintainers = with maintainers; [ nico202 ];
+    };
+  };
+
   minidb = buildPythonPackage rec {
     name = "minidb-2.0.1";
 

From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] pythonPackages.traitsui: init at 5.1.0
Date: Tue, 25 Oct 2016 11:59:34 +0000
Message-ID: <19853.patch.ced3656ae9d4@nixpkgs.nixlore.dev>
In-Reply-To: <19853@nixpkgs.nixlore.dev>
References: <19853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19853/commits/ced3656ae9d44ded904886251243a25e1d288308
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1e50f455698e..77ec214df5c4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23656,6 +23656,28 @@ in {
     };
   };
 
+  traitsui = buildPythonPackage rec {
+    name = "traitsui-${version}";
+    version = "5.1.0";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/t/traitsui/${name}.tar.gz";
+      sha256 = "8f68b4a4fcc23837fda89af66a0100fb23f0574204838b4790f5109a69924fb8";
+    };
+
+    buildInputs = with self; [ nose ];
+    propagatedBuildInputs = with self; [ traits pyface ];
+
+    checkPhase = ''
+      nosetests
+    '';
+
+    meta = {
+      description = "Traits-capable user interfaces";
+      homepage = https://docs.enthought.com/traitsui;
+      license = licenses.bsd3;
+    };
+  };
 
   transaction = buildPythonPackage rec {
     name = "transaction-${version}";

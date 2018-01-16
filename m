From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.progressbar2: init at 3.12.0
Date: Tue, 16 Jan 2018 03:42:55 +0000
Message-ID: <33920.patch.99e035ac7084@nixpkgs.nixlore.dev>
In-Reply-To: <33920@nixpkgs.nixlore.dev>
References: <33920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33920/commits/99e035ac7084667e5bd019dc9964092c30b7029b
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 10705d02d6bc..cb012ed84b4b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14580,6 +14580,29 @@ in {
     };
   });
 
+  progressbar2 = buildPythonPackage (rec {
+    name = "progressbar2-${version}";
+    version = "3.12.0";
+
+    src = pkgs.fetchFromGitHub {
+      owner = "WoLpH";
+      repo = "python-progressbar";
+      rev = "v${version}";
+      sha256 = "1gk45sh8cd0kkyvzcvx95z6nlblmyx0x189mjfv3vfa43cr1mb0f";
+    };
+
+    buildInputs = with self; [ pytest ];
+    propagatedBuildInputs = with self; [ python-utils ];
+    doCheck = false;
+
+    meta = {
+      homepage = https://progressbar-2.readthedocs.io/en/latest/;
+      description = "Text progressbar library for python";
+      license = licenses.bsd3;
+      maintainers = with maintainers; [ ashgillman ];
+    };
+  });
+
   ldap = callPackage ../development/python-modules/ldap {
     inherit (pkgs) openldap cyrus_sasl openssl;
   };

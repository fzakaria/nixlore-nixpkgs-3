From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.closure-linter: init at 2.3.19
Date: Sat, 09 Apr 2016 03:24:08 +0000
Message-ID: <14550.patch.cd69c05a5021@nixpkgs.nixlore.dev>
In-Reply-To: <14550@nixpkgs.nixlore.dev>
References: <14550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14550/commits/cd69c05a5021f8fcf613ed7fb18df5b208c2e915
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9e3605827d3f..270c5c1b4ae1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3266,6 +3266,30 @@ in modules // {
     };
   });
 
+  /* There is a project called "closure-linter" on PyPI that is the
+     same as this, but it does not appear to be owned by Google.
+     So we're pulling from Google's GitHub repo instead. */
+  closure-linter = buildPythonPackage rec {
+    name = "closure-linter-${version}";
+    version = "2.3.19";
+
+    /* This project has no Python 3 support, as noted by
+       https://github.com/google/closure-linter/issues/81 */
+    disabled = isPy3k;
+
+    propagatedBuildInputs = with self; [ gflags ];
+    src = pkgs.fetchgit {
+      url = "https://github.com/google/closure-linter";
+      rev = "5c27529075bb88bdc45e73008f496dec8438d658";
+      sha256 = "076c7q7pr7akfvq5y8lxr1ab81wwps07gw00igdkcxnc5k9dzxwc";
+    };
+    meta = {
+      description = "Checks JavaScript files against Google's style guide.";
+      homepage = "https://developers.google.com/closure/utilities/";
+      license = with licenses; [ asl20 ];
+    };
+  };
+
   cloudpickle = buildPythonPackage rec {
     name = "cloudpickle-${version}";
     version = "0.1.1";

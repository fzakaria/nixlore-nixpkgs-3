From: "Dario Bertini" <berdario@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Pipenv: init at 8.2.7
Date: Sun, 15 Oct 2017 16:28:22 +0000
Message-ID: <30442.patch.84abe12224f2@nixpkgs.nixlore.dev>
In-Reply-To: <30442@nixpkgs.nixlore.dev>
References: <30442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30442/commits/84abe12224f2ce632878ef8b86b677c32b3a25ab
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ff9d137467c..026861051b73 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15578,6 +15578,27 @@ in {
     };
   };
 
+  pipenv = buildPythonPackage rec {
+    name = "pipenv-8.2.7";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/p/pipenv/${name}.tar.gz";
+      sha256 = "08wkxs6qqgzxamym523bjv7zahg8p9v18x0yi9vwclij5k91iyzm";
+    };
+
+    LC_ALL = "en_US.UTF-8";
+
+    propagatedBuildInputs = with self; [ pew pip requests flake8 ];
+
+    doCheck = false;
+
+    meta = {
+      description = "Python Development Workflow for Humans";
+      license = licenses.mit;
+      platforms = platforms.all;
+    };
+  };
+
   pip-tools = callPackage ../development/python-modules/pip-tools {
     glibcLocales = pkgs.glibcLocales;
   };

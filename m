From: "SLNOS" <anonymous@wired>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pythonPackages: mps-youtube: 0.2.7.1 -> 0.2.7.1-20170828
Date: Tue, 05 Sep 2017 11:35:07 +0000
Message-ID: <29017.patch.845f6fbf7aa3@nixpkgs.nixlore.dev>
In-Reply-To: <29017@nixpkgs.nixlore.dev>
References: <29017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29017/commits/845f6fbf7aa37594dec4bdc7a474c569030b55cb
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating to development revision because YouTube broke 0.2.7.1.
---
 .../video/mps-youtube/default.nix             | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 34 +------------------
 2 files changed, 35 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/applications/video/mps-youtube/default.nix

diff --git a/pkgs/applications/video/mps-youtube/default.nix b/pkgs/applications/video/mps-youtube/default.nix
new file mode 100644
index 000000000000..96266c8fb32b
--- /dev/null
+++ b/pkgs/applications/video/mps-youtube/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, buildPythonPackage, isPy3k, fetchFromGitHub, pafy, pyperclip }:
+
+buildPythonPackage rec {
+  name = "mps-youtube-${version}";
+  version = "0.2.7.1-20170828";
+
+  disabled = !isPy3k;
+
+  src = fetchFromGitHub {
+    owner = "mps-youtube";
+    repo = "mps-youtube";
+    rev = "6b03b67685165790a5fb238d82a16421cf81458a";
+    sha256 = "0dqwj1dzbzgkqqhvia2r5jkgaa7r3vdcxb8jmp70rbliv1ylz56q";
+  };
+
+  propagatedBuildInputs = [ pafy pyperclip ];
+
+  # before check create a directory and redirect XDG_CONFIG_HOME to it
+  preCheck = ''
+    mkdir -p check-phase
+    export XDG_CONFIG_HOME=$(pwd)/check-phase
+  '';
+
+  # disabled due to error in loading unittest
+  # don't know how to make test from: <mps_youtube. ...>
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Terminal based YouTube player and downloader";
+    homepage = src.meta.homepage;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ odi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 320de24c9a55..c565ab95fd86 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -26763,39 +26763,7 @@ EOF
     };
   };
 
-
-  mps-youtube = buildPythonPackage rec {
-    name = "mps-youtube-${version}";
-    version = "0.2.7.1";
-
-    disabled = (!isPy3k);
-
-    # disabled due to error in loading unittest
-    # don't know how to make test from: <mps_youtube. ...>
-    doCheck = false;
-
-    # before check create a directory and redirect XDG_CONFIG_HOME to it
-    preCheck = ''
-      mkdir -p check-phase
-      export XDG_CONFIG_HOME=$(pwd)/check-phase
-    '';
-
-    src = pkgs.fetchFromGitHub {
-      owner = "mps-youtube";
-      repo = "mps-youtube";
-      rev = "v${version}";
-      sha256 = "16zn5gwb3568w95lr21b88zkqlay61p1541sa9c3x69zpi8v0pys";
-    };
-
-    propagatedBuildInputs = with self; [ pafy ];
-
-    meta = with stdenv.lib; {
-      description = "Terminal based YouTube player and downloader";
-      homepage = http://github.com/np1/mps-youtube;
-      license = licenses.gpl3;
-      maintainers = with maintainers; [ odi ];
-    };
-  };
+  mps-youtube = callPackage ../applications/video/mps-youtube { };
 
   d2to1 = buildPythonPackage rec {
     name = "d2to1-${version}";

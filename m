From: "SLNOS" <anonymous@wired>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] pythonPackages: comp: init at 0.3.12
Date: Tue, 05 Sep 2017 11:35:04 +0000
Message-ID: <29017.patch.461b534dc2ad@nixpkgs.nixlore.dev>
In-Reply-To: <29017@nixpkgs.nixlore.dev>
References: <29017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29017/commits/461b534dc2ad258719ba622d2aef073e42207432
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/comp/default.nix | 26 ++++++++++++++++++++++++
 pkgs/top-level/python-packages.nix       |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/video/comp/default.nix

diff --git a/pkgs/applications/video/comp/default.nix b/pkgs/applications/video/comp/default.nix
new file mode 100644
index 000000000000..9b701dc2c2db
--- /dev/null
+++ b/pkgs/applications/video/comp/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, buildPythonPackage, isPy3k, fetchFromGitHub, youtube-dl, mpv }:
+
+buildPythonPackage rec {
+  name = "comp-${version}";
+  version = "0.3.12";
+
+  disabled = !isPy3k;
+
+  src = fetchFromGitHub {
+    owner = "McSinyx";
+    repo = "comp";
+    rev = "${version}";
+    sha256 = "0wrkhgyd0q20pl5s0agk8dmcb38lnpy36g0wln0r28k2h86lkz01";
+  };
+
+  propagatedBuildInputs = [ youtube-dl mpv ];
+
+  # no tests
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Command-line YouTube player";
+    homepage = src.meta.homepage;
+    license = licenses.agpl3;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f78cb4b44ac..530d60a4bb5c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1730,6 +1730,8 @@ in {
     };
   };
 
+  comp = callPackage ../applications/video/comp { };
+
   constantly = callPackage ../development/python-modules/constantly { };
 
   cornice = buildPythonPackage rec {

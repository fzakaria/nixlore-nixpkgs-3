From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kcachegrind: init at 2017-02-25
Date: Fri, 10 Mar 2017 19:42:31 +0000
Message-ID: <23721.patch.dba5ae5785f8@nixpkgs.nixlore.dev>
In-Reply-To: <23721@nixpkgs.nixlore.dev>
References: <23721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23721/commits/dba5ae5785f80af0f053c112bfeffd9b5ce31c10
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/kcachegrind/default.nix    | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/tools/analysis/kcachegrind/default.nix

diff --git a/pkgs/development/tools/analysis/kcachegrind/default.nix b/pkgs/development/tools/analysis/kcachegrind/default.nix
new file mode 100644
index 000000000000..d57db86ade47
--- /dev/null
+++ b/pkgs/development/tools/analysis/kcachegrind/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub, extra-cmake-modules, kdeFrameworks, php }:
+# php is for pprof2calltree
+
+stdenv.mkDerivation rec {
+  name = "kcachegrind-${version}";
+
+  version = "2017-02-25";
+
+  src = fetchFromGitHub {
+    owner = "KDE";
+    repo = "kcachegrind";
+    rev = "3c0f3423e58f65f93bf062b319a346dcea11daff";
+    sha256 = "0qpvrkiir5yclsqxmwsbs8s6dkl9msx3nynnskrx2vf4nikxp2i1";
+  };
+
+  nativeBuildInputs = [ extra-cmake-modules ];
+
+  buildInputs = with kdeFrameworks; [
+    karchive kcoreaddons kdoctools ki18n kio kwidgetsaddons kxmlgui
+  ] ++ [ php ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    license = with licenses; [ gpl2 ];
+    maintainers = with maintainers; [ orivej ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa03b80c3f74..2a78ab809ae9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6550,6 +6550,8 @@ with pkgs;
 
   jenkins-job-builder = pythonPackages.jenkins-job-builder;
 
+  kcachegrind = callPackage ../development/tools/analysis/kcachegrind { };
+
   kconfig-frontends = callPackage ../development/tools/misc/kconfig-frontends {
     gperf = gperf_3_0;
   };

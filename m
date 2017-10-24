From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] statusnotifier: init at 1.0.0
Date: Tue, 24 Oct 2017 14:02:22 +0000
Message-ID: <30764.patch.d6f7ec9a219b@nixpkgs.nixlore.dev>
In-Reply-To: <30764@nixpkgs.nixlore.dev>
References: <30764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30764/commits/d6f7ec9a219b89ad40d07a4e8e3c094252aaa6e5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/statusnotifier/default.nix      | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/libraries/statusnotifier/default.nix

diff --git a/pkgs/development/libraries/statusnotifier/default.nix b/pkgs/development/libraries/statusnotifier/default.nix
new file mode 100644
index 000000000000..235b7612e3c7
--- /dev/null
+++ b/pkgs/development/libraries/statusnotifier/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchFromGitHub, gtk_doc, libtool, automake, autoconf, pkgconfig, gtk3 }:
+
+let
+  pname = "statusnotifier";
+  version = "1.0.0";
+in stdenv.mkDerivation {
+  name = "${pname}-${version}";
+
+  src = fetchFromGitHub {
+    owner = "jjk-jacky";
+    repo = "${pname}";
+    rev = "${version}";
+    sha256 = "12ybfnk3f2aq01fibx58nc6cn7zwscs4d9b01wlnzfyfmr0a207a";
+  };
+
+  nativeBuildInputs = [ gtk_doc libtool automake autoconf pkgconfig ];
+  buildInputs = [ gtk3 ];
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  preBuild = ''
+    patchShebangs src
+  '';
+
+  configureFlags = [
+    "--enable-example"
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f4d920ee6510..c38723c500e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10227,6 +10227,8 @@ with pkgs;
 
   re2 = callPackage ../development/libraries/re2 { };
 
+  statusnotifier = callPackage ../development/libraries/statusnotifier { };
+
   qbs = callPackage ../development/tools/build-managers/qbs { };
 
   qca2 = callPackage ../development/libraries/qca2 { qt = qt4; };

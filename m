From: "Tom Ient" <tom@ient.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gtk3-nocsd: init at 3
Date: Sun, 29 Sep 2019 18:52:36 +0000
Message-ID: <70030.patch.3f4f06b11e2b@nixpkgs.nixlore.dev>
In-Reply-To: <70030@nixpkgs.nixlore.dev>
References: <70030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70030/commits/3f4f06b11e2b918e5e6d356726b38059a989b1d8
X-GitHub-Login: Abbie5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../libraries/gtk3-nocsd/default.nix          | 34 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/libraries/gtk3-nocsd/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5f4912daa684..07e5cbbb1cc5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4888,6 +4888,12 @@
     github = "pcarrier";
     name = "Pierre Carrier";
   };
+  peanutbutter144 = {
+    email = "tom@ient.me";
+    github = "peanutbutter144";
+    githubID = 43531981;
+    name = "Tom Ient";
+  };
   periklis = {
     email = "theopompos@gmail.com";
     github = "periklis";
diff --git a/pkgs/development/libraries/gtk3-nocsd/default.nix b/pkgs/development/libraries/gtk3-nocsd/default.nix
new file mode 100644
index 000000000000..b850d11fc384
--- /dev/null
+++ b/pkgs/development/libraries/gtk3-nocsd/default.nix
@@ -0,0 +1,34 @@
+{ stdenv
+, fetchFromGitHub
+, pkgconfig
+, gtk3
+, gobject-introspection
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gtk3-nocsd";
+  version = "3";
+
+  src = fetchFromGitHub {
+    owner = "PCMan";
+    repo = "gtk3-nocsd";
+    rev = "v${version}";
+    sha256 = "1x3bk03qilnvbrg7xgw26his5w21lwsbvy4ll23inqfyh4rszllb";
+  };
+
+  nativeBuildInputs = [
+    pkgconfig
+    gtk3
+    gobject-introspection
+  ];
+
+  makeFlags = [ "prefix=$(out)" ];
+
+  meta = with stdenv.lib; {
+    description = "A hack to disable gtk+ 3 client side decoration";
+    homepage = https://github.com/PCMan/gtk3-nocsd;
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ peanutbutter144 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e394eb8b4e4..d20cc0693631 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11247,6 +11247,8 @@ in
     inherit (darwin.apple_sdk.frameworks) AppKit Cocoa;
   };
 
+  gtk3-nocsd = callPackage ../development/libraries/gtk3-nocsd { };
+
   # On darwin gtk uses cocoa by default instead of x11.
   gtk3-x11 = gtk3.override {
     cairo = cairo.override { x11Support = true; };

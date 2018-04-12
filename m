From: "Thor Erik Lie" <thor@thorerik.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mopidy-mpris: init at 1.4.0
Date: Thu, 12 Apr 2018 12:12:41 +0000
Message-ID: <38842.patch.c2cba4eca2a4@nixpkgs.nixlore.dev>
In-Reply-To: <38842@nixpkgs.nixlore.dev>
References: <38842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38842/commits/c2cba4eca2a4c99f44956f0ff9da423a4114422a
X-GitHub-Login: aidabeorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  5 ++++
 .../audio/mopidy-mpris/default.nix            | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/audio/mopidy-mpris/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5f47c859a8ec..894fddd1319e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3631,6 +3631,11 @@
     github = "ctheune";
     name = "Christian Theune";
   };
+  thorerik = {
+    name = "Thor Erik Lie";
+    email = "thor@thorerik.com";
+    github = "thorerik";
+  };
   thoughtpolice = {
     email = "aseipp@pobox.com";
     github = "thoughtpolice";
diff --git a/pkgs/applications/audio/mopidy-mpris/default.nix b/pkgs/applications/audio/mopidy-mpris/default.nix
new file mode 100644
index 000000000000..76fced97446a
--- /dev/null
+++ b/pkgs/applications/audio/mopidy-mpris/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchFromGitHub, pythonPackages, mopidy }:
+
+pythonPackages.buildPythonApplication rec {
+  name = "mopidy-mpris-${version}";
+
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "mopidy";
+    repo = "mopidy-mpris";
+    rev = "v${version}";
+    sha256 = "0a8hd7vcvy2whmb9qamafx787rjnvnkz4z36ncnydi0dirbnc3d1";
+  };
+
+  propagatedBuildInputs = with pythonPackages; [ mopidy ];
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Mopidy extension for controlling Mopidy via dbus";
+    license = licenses.asl20;
+    maintainers = [ maintainers.thorerik ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ff147c496a69..ba78540eb9ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16772,6 +16772,8 @@ with pkgs;
 
   mopidy-mopify = callPackage ../applications/audio/mopidy-mopify { };
 
+  mopidy-mpris = callPackage ../applications/audio/mopidy-mpris { };
+
   mopidy-spotify-tunigo = callPackage ../applications/audio/mopidy-spotify-tunigo { };
 
   mopidy-youtube = callPackage ../applications/audio/mopidy-youtube { };

From: "Kosyrev Serge" <serge.kosyrev@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aview: new at 1.3.0rc1-debian4
Date: Wed, 15 Jan 2020 00:17:07 +0000
Message-ID: <77711.patch.9aec1c70507b@nixpkgs.nixlore.dev>
In-Reply-To: <77711@nixpkgs.nixlore.dev>
References: <77711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77711/commits/9aec1c70507b57e08a06a6352ed88e399c0b0434
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/aview/default.nix | 25 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/graphics/aview/default.nix

diff --git a/pkgs/applications/graphics/aview/default.nix b/pkgs/applications/graphics/aview/default.nix
new file mode 100644
index 000000000000..1c23db74dd53
--- /dev/null
+++ b/pkgs/applications/graphics/aview/default.nix
@@ -0,0 +1,25 @@
+{ lib, stdenv, fetchFromGitHub, aalib, ncurses }:
+
+stdenv.mkDerivation rec {
+  pname = "aview";
+  version = "1.3.0rc1-debian4";
+
+  src = fetchFromGitHub {
+    owner = "deepfire";
+    repo = "aview";
+    rev = "c128170199aa3516649ad9ed806af30849f19ffc";
+    sha256 = "1gikxn2z12rfbb9vdf7pgrjk2kvr83bk1hycmijvdnbls6l87cyp";
+  };
+
+  buildInputs = [
+    aalib ncurses
+  ];
+
+  meta = {
+    homepage = http://aa-project.sourceforge.net/;
+    description = "Aview is a high quality ascii-art image(pnm) browser and animation(fli/flc) player.";
+    license = stdenv.lib.licenses.gpl2;
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ lib.maintainers.deepfire ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 027fed9cfb18..d56d90099924 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18082,6 +18082,8 @@ in
 
   autotrace = callPackage ../applications/graphics/autotrace {};
 
+  aview = callPackage ../applications/graphics/aview { };
+
   avocode = callPackage ../applications/graphics/avocode {};
 
   azpainter = callPackage ../applications/graphics/azpainter { };

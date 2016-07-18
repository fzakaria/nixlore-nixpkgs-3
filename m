From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] doctl: init at 1.3.1
Date: Mon, 18 Jul 2016 13:47:35 +0000
Message-ID: <17066.patch.b2bbb776cc97@nixpkgs.nixlore.dev>
In-Reply-To: <17066@nixpkgs.nixlore.dev>
References: <17066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17066/commits/b2bbb776cc972ea8f71c0ab57df4aa454ece464d
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/doctl/default.nix | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/tools/doctl/default.nix

diff --git a/pkgs/development/tools/doctl/default.nix b/pkgs/development/tools/doctl/default.nix
new file mode 100644
index 000000000000..2377d7f320de
--- /dev/null
+++ b/pkgs/development/tools/doctl/default.nix
@@ -0,0 +1,15 @@
+{ stdenv, buildGoPackage, fetchFromGitHub }:
+
+buildGoPackage rec {
+  name = "doctl-${version}";
+  version = "1.3.1";
+  rev = "a57555c195d06bc7aa5037af77fde0665ad1231f";
+  goPackagePath = "github.com/digitalocean/doctl";
+
+  src = fetchFromGitHub {
+    owner = "digitalocean";
+    repo = "doctl";
+    rev = "${rev}";
+    sha256 = "03z652fw0a628gv666w8vpi05a4sdilvs1j5scjhcbi82zsbkvma";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4007eaf328f7..108558220a12 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6278,6 +6278,8 @@ in
 
   docutils = pythonPackages.docutils;
 
+  doctl = callPackage ../development/tools/doctl { };
+
   dot2tex = pythonPackages.dot2tex;
 
   doxygen = callPackage ../development/tools/documentation/doxygen {

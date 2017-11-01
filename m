From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xandikos: init at 0.0.11
Date: Wed, 01 Nov 2017 16:22:36 +0000
Message-ID: <31096.patch.3ea6aa59a6b7@nixpkgs.nixlore.dev>
In-Reply-To: <31096@nixpkgs.nixlore.dev>
References: <31096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31096/commits/3ea6aa59a6b7e0452a47bd997fe5a4250f8966a6
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/xandikos/default.nix | 31 +++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/servers/xandikos/default.nix

diff --git a/pkgs/servers/xandikos/default.nix b/pkgs/servers/xandikos/default.nix
new file mode 100644
index 000000000000..cac4120e6fb9
--- /dev/null
+++ b/pkgs/servers/xandikos/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, python3Packages }:
+
+python3Packages.buildPythonApplication rec {
+  version = "0.0.11";
+  name = "xandikos-${version}";
+
+  src = fetchFromGitHub {
+    owner = "jelmer";
+    repo = "xandikos";
+    rev = "v${version}";
+    sha256 = "0qkgcsj702g6aniawv1lya3qddbq9x67c4577klfzw7jk9kybqyc";
+  };
+
+  doCheck = false;
+
+  propagatedBuildInputs = with python3Packages; [
+    icalendar
+    dulwich
+    defusedxml
+    jinja2
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/jelmer/xandikos;
+    description = "Lightweight CalDAV/CardDAV server";
+    license = licenses.gpl3Plus;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ matthiasbeyer ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 93a14e062190..f7fc19eb072b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13734,6 +13734,8 @@ in
 
   x265 = callPackage ../development/libraries/x265 { };
 
+  xandikos = callPackage ../servers/xandikos { };
+
   inherit (callPackages ../development/libraries/xapian { })
     xapian_1_2_22 xapian_1_4;
   xapian = xapian_1_4;

From: =?utf-8?q?Nguy=E1=BB=85n_Gia_Phong?= <vn.mcsinyx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus-table-vietnamese: init at 20190825
Date: Sun, 29 Dec 2019 08:36:52 +0000
Message-ID: <76632.patch.4822cc68ee9e@nixpkgs.nixlore.dev>
In-Reply-To: <76632@nixpkgs.nixlore.dev>
References: <76632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76632/commits/4822cc68ee9ed4117f0051f3044f71cd83588fa5
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../ibus-table-vietnamese/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/tools/inputmethods/ibus-engines/ibus-table-vietnamese/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6751d00f451a..796fa932867e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4307,6 +4307,12 @@
     githubId = 158568;
     name = "Matthias C. M. Troffaes";
   };
+  McSinyx = {
+    email = "vn.mcsinyx@gmail.com";
+    github = "McSinyx";
+    githubId = 13689192;
+    name = "Nguyễn Gia Phong";
+  };
   mdaiter = {
     email = "mdaiter8121@gmail.com";
     github = "mdaiter";
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-table-vietnamese/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-table-vietnamese/default.nix
new file mode 100644
index 000000000000..294dd9857610
--- /dev/null
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-table-vietnamese/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchFromGitHub, pkgconfig, ibus, ibus-table, python3 }:
+
+stdenv.mkDerivation rec {
+  pname = "ibus-table-vietnamese";
+  version = "20190825";
+
+  src = fetchFromGitHub {
+    owner = "McSinyx";
+    repo = "ibus-table-vietnamese";
+    rev = "32d577929a2f65c20287d773f112354a41aa52e6";
+    sha256 = "0i86rbhrjxbvkkxib37hsvrm610qi2gi624an94plw243hffnz32";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+  buildInputs = [ ibus ibus-table python3 ];
+
+  preBuild = ''
+    export HOME=$(mktemp -d)/ibus-table-vietnamese
+  '';
+
+  preInstall = ''
+    export DATADIR=$out/share
+  '';
+
+  postFixup = ''
+    rm -rf $HOME
+  '';
+
+  meta = with stdenv.lib; {
+    isIbusEngine = true;
+    description  = "Telex and VNI IM for ibus-table";
+    homepage     = https://github.com/McSinyx/ibus-table-vietnamese;
+    license      = licenses.gpl3Plus;
+    platforms    = platforms.linux;
+    maintainers  = with maintainers; [ McSinyx ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 87169b5296ce..f1e3169b9a7d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2471,6 +2471,10 @@ in
       ibus-table = ibus-engines.table;
     };
 
+    table-vietnamese = callPackage ../tools/inputmethods/ibus-engines/ibus-table-vietnamese {
+      ibus-table = ibus-engines.table;
+    };
+
     uniemoji = callPackage ../tools/inputmethods/ibus-engines/ibus-uniemoji { };
 
     typing-booster-unwrapped = callPackage ../tools/inputmethods/ibus-engines/ibus-typing-booster { };

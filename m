From: "Amelorate" <ameilorate2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nmfd: init at 1.1.3
Date: Thu, 27 Dec 2018 01:04:32 +0000
Message-ID: <52948.patch.31c8a9d31f80@nixpkgs.nixlore.dev>
In-Reply-To: <52948@nixpkgs.nixlore.dev>
References: <52948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52948/commits/31c8a9d31f808287f083c7a3ca11568f456d5c85
X-GitHub-Login: Ameliorate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  |  5 +++++
 pkgs/tools/misc/nmfd/default.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 3 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/misc/nmfd/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 48474b21235d..945b73b9c9f9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -231,6 +231,11 @@
     github = "ambrop72";
     name = "Ambroz Bizjak";
   };
+  amelorate = {
+    email = "ameilorate2+nixos@gmail.com";
+    github = "Ameliorate";
+    name = "Amelorate";
+  };
   amiddelk = {
     email = "amiddelk@gmail.com";
     github = "amiddelk";
diff --git a/pkgs/tools/misc/nmfd/default.nix b/pkgs/tools/misc/nmfd/default.nix
new file mode 100644
index 000000000000..c8433edf7753
--- /dev/null
+++ b/pkgs/tools/misc/nmfd/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "nmfd";
+  version = "1.1.3";
+  src = fetchFromGitHub {
+    owner = "Ameliorate";
+    repo = "nmfd";
+    rev = "v${version}";
+    sha256 = "1gk3kz9m8547yn9w7cr4a3nlg5pq7z86mksv2ayrmvcicm6m0ifc";
+  };
+
+  makeFlags = [ "INSTALL_PATH=$(out)/bin/" "MANUAL_PATH=$(out)/share/man/man1" ];
+
+  preBuild = ''
+    mkdir -p $out/bin
+    '';
+
+  meta = with stdenv.lib; {
+    description = "A simple utility to watch the state of the side-buttons on most models of Razer Naga mice";
+    homepage = https://github.com/Ameliorate/nmfd;
+    license = licenses.mit;
+    maintainers = [ maintainers.amelorate ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dbf1c2e4e39d..b20b0af64d07 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3867,6 +3867,8 @@ in
 
   nixnote2 = libsForQt5.callPackage ../applications/misc/nixnote2 { };
 
+  nmfd = callPackage ../tools/misc/nmfd { };
+
   nodejs = hiPrio nodejs-8_x;
 
   nodejs-slim = nodejs-slim-6_x;

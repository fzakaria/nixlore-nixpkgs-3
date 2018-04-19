From: "Ashley Valent" <ashley.valent@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spdk: init at 18.04-pre
Date: Thu, 19 Apr 2018 06:12:17 +0000
Message-ID: <39138.patch.7d44b6525cc9@nixpkgs.nixlore.dev>
In-Reply-To: <39138@nixpkgs.nixlore.dev>
References: <39138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39138/commits/7d44b6525cc967057c4dc175716dc6576079c3db
X-GitHub-Login: avalent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Storage Performance Development Kit (SPDK) provides a set of tools
and libraries for writing high performance, scalable, user-mode storage
applications.
---
 maintainers/maintainer-list.nix    |  5 +++
 pkgs/misc/drivers/spdk/default.nix | 49 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 3 files changed, 56 insertions(+)
 create mode 100644 pkgs/misc/drivers/spdk/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8c5fdec0bd7e..52e0c7626712 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -488,6 +488,11 @@
     github = "auntie";
     name = "Jonathan Glines";
   };
+  avalent = {
+    email = "ashley.valent@gmail.com";
+    github = "avalent";
+    name = "Ashley Valent";
+  };
   avnik = {
     email = "avn@avnik.info";
     github = "avnik";
diff --git a/pkgs/misc/drivers/spdk/default.nix b/pkgs/misc/drivers/spdk/default.nix
new file mode 100644
index 000000000000..9ac9c335ebf8
--- /dev/null
+++ b/pkgs/misc/drivers/spdk/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenv
+, numactl
+, libaio
+, cunit
+, libuuid
+, fetchFromGitHub
+, gcc
+, openssl
+, python
+}:
+
+stdenv.mkDerivation rec {
+  name = "spdk-${version}";
+  version = "v18.04-pre";
+
+  src = fetchFromGitHub {
+    repo = "spdk";
+    owner = "spdk";
+    rev = "a3f8876777762f9b99544b78ee0b24ff66266c5c";
+    sha256 = "1hb22h8c8b3q91ypfj084ic8gw1fibhfckivfgl334hbbxvay0j0";
+    fetchSubmodules = true;
+  };
+
+  CFLAGS = "-msha -msse4.1 -mssse3";
+
+  buildInputs = [
+    cunit
+    gcc
+    libaio
+    libuuid
+    numactl
+    python
+    openssl
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = "http://www.spdk.io";
+    description = "The Storage Performance Development Kit (SPDK)";
+    longDescription = ''
+      The Storage Performance Development Kit (SPDK) provides a set of tools and
+      libraries for writing high performance, scalable, user-mode storage
+      applications.
+    '';
+    license = licenses.bsdOriginal;
+    maintainers = with maintainers; [ avalent ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9dc8582dde48..059fac64b902 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20860,6 +20860,8 @@ with pkgs;
     hasktags = haskellPackages.hasktags;
   };
 
+  spdk = callPackage ../misc/drivers/spdk { };
+
   splix = callPackage ../misc/cups/drivers/splix { };
 
   steamcontroller = callPackage ../misc/drivers/steamcontroller { };

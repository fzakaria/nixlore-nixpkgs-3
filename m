From: "stewart" <stewart@chaatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] with #ewemoa's help he added the libcouchbase library
Date: Thu, 18 Sep 2014 09:22:46 +0000
Message-ID: <4140.patch.e686cdb84abd@nixpkgs.nixlore.dev>
In-Reply-To: <4140@nixpkgs.nixlore.dev>
References: <4140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4140/commits/e686cdb84abd23800c81b0272f45e0c1d65671a2
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libcouchbase/default.nix        | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/libraries/libcouchbase/default.nix

diff --git a/pkgs/development/libraries/libcouchbase/default.nix b/pkgs/development/libraries/libcouchbase/default.nix
new file mode 100644
index 000000000000..6c7a8fa0a624
--- /dev/null
+++ b/pkgs/development/libraries/libcouchbase/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, fetchgit
+, autoconf, automake, libtool, pkgconfig, perl, git
+, libevent, openssl
+}:
+
+stdenv.mkDerivation rec {
+  name = "libcouchbase-2.4.1";
+
+  src = fetchgit {
+    url = "https://github.com/couchbase/libcouchbase.git";
+    rev = "bd3a20f9e18a69dca199134956fd4ad3e1b80ca8";
+    sha256 = "6bc4e9e8cea7d1b5e404457adb80905c39ae9a206d516c10d64597a330f069cb";
+    leaveDotGit = true;
+  };
+
+  preConfigure = ''
+    patchShebangs ./config/
+    ./config/autorun.sh
+  '';
+
+  configureFlags = "--disable-couchbasemock";
+
+  buildInputs = [
+    autoconf automake libtool pkgconfig perl git
+    libevent openssl
+  ];
+
+  meta = {
+    description = "";
+    homepage = "";
+    license = stdenv.lib.licenses.asl20;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e30d149c95e4..1c4726be4d2b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1456,6 +1456,8 @@ let
 
   libconfig = callPackage ../development/libraries/libconfig { };
 
+  libcouchbase = callPackage ../development/libraries/libcouchbase { };
+
   libee = callPackage ../development/libraries/libee { };
 
   libestr = callPackage ../development/libraries/libestr { };

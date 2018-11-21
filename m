From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libcondordrmaa: init at 1.6.2
Date: Wed, 21 Nov 2018 23:58:43 +0000
Message-ID: <50900.patch.f85f33490011@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900/commits/f85f33490011661cc2fa77a52c68b592d1545c88
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libcondordrmaa/default.nix      | 28 +++++++++++++++++++
 .../libraries/libcondordrmaa/setup-hook.sh    |  1 +
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/libraries/libcondordrmaa/default.nix
 create mode 100644 pkgs/development/libraries/libcondordrmaa/setup-hook.sh

diff --git a/pkgs/development/libraries/libcondordrmaa/default.nix b/pkgs/development/libraries/libcondordrmaa/default.nix
new file mode 100644
index 000000000000..466d18868f7d
--- /dev/null
+++ b/pkgs/development/libraries/libcondordrmaa/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "libcondordrmaa-${version}";
+  version = "1.6.2";
+
+  src = fetchurl {
+    url = "http://parrot.cs.wisc.edu/externals/drmaa-${version}.tar.gz";
+    sha256 = "0yxrlp38qj60b5f74anlnr89ihijs2kmig9y0rwxwzian59cyawh";
+  };
+
+  soext = stdenv.hostPlatform.extensions.sharedLibrary;
+
+  installPhase = ''
+    install -Dm755 libdrmaa${soext} "$out"/lib/libdrmaa${soext}
+    install -Dm644 drmaa.h "$out"/include/drmaa.h
+  '';
+
+  setupHook = ./setup-hook.sh;
+
+  meta = with stdenv.lib; {
+    description = "Implementation of DRMAA 1.0 API on top of htcondor CLI";
+    homepage = https://sourceforge.net/projects/condor-ext/;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ veprbl ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/libcondordrmaa/setup-hook.sh b/pkgs/development/libraries/libcondordrmaa/setup-hook.sh
new file mode 100644
index 000000000000..85c885a21dad
--- /dev/null
+++ b/pkgs/development/libraries/libcondordrmaa/setup-hook.sh
@@ -0,0 +1 @@
+export DRMAA_LIBRARY_PATH=@out@/lib/libdrmaa@soext@
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57f65c28deb2..eeddf82481c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10408,6 +10408,8 @@ with pkgs;
 
   libclxclient = callPackage ../development/libraries/libclxclient  { };
 
+  libcondordrmaa = callPackage ../development/libraries/libcondordrmaa { };
+
   libconfuse = callPackage ../development/libraries/libconfuse { };
 
   inherit (gnome3) libcroco;

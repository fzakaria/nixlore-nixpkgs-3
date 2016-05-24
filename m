From: "Andrey Trachenko" <goodrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] simavr: init at 1.3
Date: Tue, 24 May 2016 21:37:54 +0000
Message-ID: <15681.patch.47ee47e5a4c1@nixpkgs.nixlore.dev>
In-Reply-To: <15681@nixpkgs.nixlore.dev>
References: <15681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15681/commits/47ee47e5a4c11016f28205343a73e77ee2307068
X-GitHub-Login: goodrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/simavr/default.nix | 35 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/tools/simavr/default.nix

diff --git a/pkgs/development/tools/simavr/default.nix b/pkgs/development/tools/simavr/default.nix
new file mode 100644
index 000000000000..5b18992a2a5b
--- /dev/null
+++ b/pkgs/development/tools/simavr/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchurl, makeWrapper, avrgcclibc, libelf, which, git, pkgconfig, freeglut, mesa }:
+
+stdenv.mkDerivation rec {
+  name = "simavr-${version}";
+  version = "1.3";
+  enableParallelBuilding = true;
+
+  src = fetchurl {
+    url = "https://github.com/buserror/simavr/archive/v${version}.tar.gz";
+    sha1 = "b1a875fb23ad819545bcb1889e5fb5470deb09c5";
+  };
+
+  unpackCmd = ''
+    tar -xvf $src
+    cd simavr-$version
+  '';
+
+  buildFlags = "LINUX_AVR_ROOTS=${avrgcclibc} SIMAVR_VERSION=${version}";
+  installFlags = buildFlags + " DESTDIR=$(out)";
+
+  phases = [ "unpackPhase" "buildPhase" "installPhase" ];
+
+  buildInputs = [ makeWrapper which git avrgcclibc libelf pkgconfig freeglut mesa ];
+
+  sourceRoot = ".";
+
+  meta = with stdenv.lib; {
+    description = "A lean and mean Atmel AVR simulator for Linux";
+    homepage    = https://github.com/buserror/simavr;
+    license     = licenses.gpl3;
+    maintainers = with maintainers; [ offline ];
+  };
+
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 302c806413cf..2f6c408bf3ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8959,6 +8959,8 @@ in
   silgraphite = callPackage ../development/libraries/silgraphite {};
   graphite2 = callPackage ../development/libraries/silgraphite/graphite2.nix {};
 
+  simavr = callPackage ../development/tools/simavr { };
+
   simgear = callPackage ../development/libraries/simgear { };
 
   simp_le = callPackage ../tools/admin/simp_le { };

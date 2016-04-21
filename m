From: "Hannu Hartikainen" <hannu.hartikainen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ag: init at 0.31.0
Date: Thu, 21 Apr 2016 13:17:37 +0000
Message-ID: <14868.patch.06d3e72782d8@nixpkgs.nixlore.dev>
In-Reply-To: <14868@nixpkgs.nixlore.dev>
References: <14868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14868/commits/06d3e72782d8eca3536c53a4d2ae6dc428475886
X-GitHub-Login: dancek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/ag/default.nix  | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/tools/text/ag/default.nix

diff --git a/pkgs/tools/text/ag/default.nix b/pkgs/tools/text/ag/default.nix
new file mode 100644
index 000000000000..6e542f2400a1
--- /dev/null
+++ b/pkgs/tools/text/ag/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl, autoconf, automake, pkgconfig, pcre, xz }:
+
+stdenv.mkDerivation rec {
+  name = "ag-0.31.0";
+
+  src = fetchurl {
+    url = "https://github.com/ggreer/the_silver_searcher/archive/0.31.0.tar.gz";
+    sha256 = "1a3xncsq3x8pci194k484s5mdqij2sirpz6dj6711n2p8mzq5g31";
+  };
+
+  buildInputs = [ autoconf automake pkgconfig pcre xz ];
+
+  buildPhase = "./build.sh --prefix $out";
+
+  meta = with stdenv.lib; {
+    homepage = "http://geoff.greer.fm/ag";
+    description = "A code-searching tool similar to ack, but faster";
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca64821e383b..b4622218a08e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -369,6 +369,8 @@ in
 
   afl = callPackage ../tools/security/afl { };
 
+  ag = callPackage ../tools/text/ag { };
+
   aha = callPackage ../tools/text/aha { };
 
   ahcpd = callPackage ../tools/networking/ahcpd { };

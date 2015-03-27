From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add package for daemonize tool
Date: Fri, 27 Mar 2015 00:46:03 +0000
Message-ID: <7020.patch.72d0d04d0a6a@nixpkgs.nixlore.dev>
In-Reply-To: <7020@nixpkgs.nixlore.dev>
References: <7020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7020/commits/72d0d04d0a6a137ff69a7436708732847335743f
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/daemonize/default.nix | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/tools/system/daemonize/default.nix

diff --git a/pkgs/tools/system/daemonize/default.nix b/pkgs/tools/system/daemonize/default.nix
new file mode 100644
index 000000000000..5b52e0feb597
--- /dev/null
+++ b/pkgs/tools/system/daemonize/default.nix
@@ -0,0 +1,18 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name    = "daemonize-${version}";
+  version = "1.7.5";
+
+  src = fetchurl {
+    url    = "https://github.com/bmc/daemonize/archive/release-${version}.tar.gz";
+    sha256 = "0sx0k05n8kyn0ma51nkjll8cs1xygmhv4qsyshxxj8apvjw20qk1";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Runs a command as a Unix daemon";
+    homepage    = http://software.clapper.org/daemonize/;
+    license     = licenses.bsd3;
+    platforms = with platforms; linux ++ freebsd ++ darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 21f473f7663d..9be631a316c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1067,6 +1067,8 @@ let
 
   dadadodo = callPackage ../tools/text/dadadodo { };
 
+  daemonize = callPackage ../tools/system/daemonize { };
+
   daq = callPackage ../applications/networking/ids/daq { };
 
   dar = callPackage ../tools/archivers/dar { };

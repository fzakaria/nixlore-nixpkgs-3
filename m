From: "Jaakko Luttinen" <jaakko.luttinen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] traccar: init at 4.2
Date: Sat, 19 Jan 2019 11:09:38 +0000
Message-ID: <54309.patch.7c4dbd258921@nixpkgs.nixlore.dev>
In-Reply-To: <54309@nixpkgs.nixlore.dev>
References: <54309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54309/commits/7c4dbd258921f6dbcda9670b893ac0857982885c
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/traccar/default.nix | 35 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 pkgs/top-level/java-packages.nix |  3 +++
 3 files changed, 40 insertions(+)
 create mode 100644 pkgs/servers/traccar/default.nix

diff --git a/pkgs/servers/traccar/default.nix b/pkgs/servers/traccar/default.nix
new file mode 100644
index 000000000000..ad197c10e979
--- /dev/null
+++ b/pkgs/servers/traccar/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchFromGitHub, maven  }:
+
+stdenv.mkDerivation rec {
+
+  pname = "traccar";
+  version = "4.2";
+
+  src = fetchFromGitHub {
+    repo = pname;
+    owner = "traccar";
+    rev = "v${version}";
+    sha256 = "1xqnqz53h5yw5l1qc2mi35pnwihjfwpfccy86wl6jphl968w1czn";
+    fetchSubmodules = true;
+  };
+
+  # How to build with Maven????
+  #
+  # Build instructions:
+  # https://www.traccar.org/build/
+
+  buildInputs = [ maven ];
+
+  buildPhase = ''
+    mvn package
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Modern GPS tracking platform";
+    homepage = https://www.traccar.org/;
+    license = licenses.asl20;
+    maintainers = with maintainers; [ jluttine ];
+    platforms = platforms.linux;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d00a87c336d..2ec41ddbf6b4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14119,6 +14119,8 @@ in
 
   shaarli-material = callPackage ../servers/web-apps/shaarli/material-theme.nix { };
 
+  traccar = callPackage ../servers/traccar { };
+
   matomo = callPackage ../servers/web-apps/matomo { };
 
   axis2 = callPackage ../servers/http/tomcat/axis2 { };
diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
index 73ed6bf9162c..fb55ae2bf45b 100644
--- a/pkgs/top-level/java-packages.nix
+++ b/pkgs/top-level/java-packages.nix
@@ -312,4 +312,7 @@ in {
 
   inherit (callPackage ../development/java-modules/xml-apis { inherit fetchMaven; })
     xmlApis_1_3_03;
+
+  inherit (callPackage ../development/java-modules/traccar { inherit mavenbuild fetchMaven; })
+    traccar_4_2;
 }

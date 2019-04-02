From: "Benjamin Smith" <polynomial@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Apache Flume Initial Package 1.9.0
Date: Tue, 02 Apr 2019 02:19:23 +0000
Message-ID: <58728.patch.293a050488ae@nixpkgs.nixlore.dev>
In-Reply-To: <58728@nixpkgs.nixlore.dev>
References: <58728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58728/commits/293a050488ae2b74c7c1d4e9f1c9413bb8883ba0
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/apache-flume/default.nix | 47 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  3 ++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/servers/apache-flume/default.nix

diff --git a/pkgs/servers/apache-flume/default.nix b/pkgs/servers/apache-flume/default.nix
new file mode 100644
index 000000000000..75d9d93d76b9
--- /dev/null
+++ b/pkgs/servers/apache-flume/default.nix
@@ -0,0 +1,47 @@
+{ stdenv, fetchurl, jre, makeWrapper, hadoop, majorVersion ? "1.9.0" }:
+
+let
+  versionMap = {
+    "1.9.0" = {
+      flumeVersion = "1.9.0";
+      sha256 = "069nnakibv4pdra06fnq08nb7qypzx8j586r4fmw8kflpxdfswq3";
+    };
+  };
+in
+
+with versionMap.${majorVersion};
+
+stdenv.mkDerivation rec {
+  version = "${flumeVersion}";
+  name = "apache-flume-${version}";
+
+  src = fetchurl {
+    url = "mirror://apache/flume/${version}/apache-flume-${version}-bin.tar.gz";
+    inherit sha256;
+  };
+
+  buildInputs = [ hadoop jre makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out
+    cp -R tools conf lib $out
+
+    mkdir -p $out/bin
+    cp bin/flume-ng $out/bin
+
+    wrapProgram $out/bin/flume-ng \
+      --set JAVA_HOME "${jre}" \
+      --set FLUME_HOME "$out" \
+      --set FLUME_JAVA_LIBRARY_PATH "${hadoop}/lib/native"
+    chmod +x $out/bin\/*
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = http://flume.apache.org;
+    description = "Flume is a distributed, reliable, and available service for efficiently collecting, aggregating, and moving large amounts of log data.";
+    license = licenses.asl20;
+    maintainers = [ ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3888fe8dda3..6238fbc97064 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8743,6 +8743,9 @@ in
   apacheKafka_2_1 = callPackage ../servers/apache-kafka { majorVersion = "2.1"; };
   apacheKafka_2_2 = callPackage ../servers/apache-kafka { majorVersion = "2.2"; };
 
+  apacheFlume = apacheFlume_1_9_0;
+  apacheFlume_1_9_0 = callPackage ../servers/apache-flume { majorVersion = "1.9.0"; };
+
   kt = callPackage ../tools/misc/kt {};
 
   arpa2cm = callPackage ../development/tools/build-managers/arpa2cm { };

From: "Ali Ahmed" <alahmed.se@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add apache-pulsar pkg with ver 2.4.0
Date: Wed, 24 Jul 2019 07:52:11 +0000
Message-ID: <65324.patch.90e5bf366867@nixpkgs.nixlore.dev>
In-Reply-To: <65324@nixpkgs.nixlore.dev>
References: <65324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65324/commits/90e5bf366867577e3719c1694cfdfd0a1728233b
X-GitHub-Login: aahmed-se
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  5 +++++
 nixos/modules/misc/ids.nix             |  1 +
 pkgs/servers/apache-pulsar/default.nix | 31 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  3 +++
 4 files changed, 40 insertions(+)
 create mode 100644 pkgs/servers/apache-pulsar/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3b3104fc4411..05050530bb07 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -250,6 +250,11 @@
     github = "akru";
     name = "Alexander Krupenkin ";
   };
+  alahmedse = {
+    email = "alahmed.se@gmail.com";
+    github = "aahmed-se";
+    name = "Ali Ahmed";
+  };
   alexarice = {
     email = "alexrice999@hotmail.co.uk";
     github = "alexarice";
diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 1047df95cdf5..273fc70ac929 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -340,6 +340,7 @@
       cockroachdb = 313;
       zoneminder = 314;
       paperless = 315;
+      apache-pulsar = 316;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
diff --git a/pkgs/servers/apache-pulsar/default.nix b/pkgs/servers/apache-pulsar/default.nix
new file mode 100644
index 000000000000..9a8e82acd1b6
--- /dev/null
+++ b/pkgs/servers/apache-pulsar/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, jre8, bash, coreutils }:
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec {
+  name = "apache-pulsar-${version}";
+  version = "2.4.0";
+
+  src = fetchurl {
+    url = "https://www.apache.org/dyn/mirrors/mirrors.cgi?action=download&filename=pulsar/pulsar-2.4.0/apache-pulsar-2.4.0-bin.tar.gz";
+    sha256 = "bb733d651382e36166f3b96f1cc4b13242a88ac325df305b693b0266795e73ec";
+  };
+
+  buildInputs = [ jre8 bash coreutils ];
+  # makeFlags = "PREFIX=$(out)";
+
+  installPhase = ''
+    mkdir -p $out
+    mkdir -p $out/bin
+    cp bin/pulsar* $out/bin
+    chmod +x $out/bin\/*
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://pulsar.apache.org;
+    description = "Apache Pulsar is an open-source distributed pub-sub messaging";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.alahmedse ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79388cefe841..afda73eb1d6d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8886,6 +8886,9 @@ in
   apacheKafka_2_1 = callPackage ../servers/apache-kafka { majorVersion = "2.1"; };
   apacheKafka_2_2 = callPackage ../servers/apache-kafka { majorVersion = "2.2"; };
 
+  apachePulsar = apachePulsar_2_4;
+  apachePulsar_2_4 = callPackage ../servers/apache-pulsar { };
+
   kt = callPackage ../tools/misc/kt {};
 
   arpa2cm = callPackage ../development/tools/build-managers/arpa2cm { };

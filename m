From: "Scalavision" <scalavision@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] added basic configuration for mill
Date: Tue, 19 Jun 2018 13:47:57 +0000
Message-ID: <42240.patch.59f5a3efb489@nixpkgs.nixlore.dev>
In-Reply-To: <42240@nixpkgs.nixlore.dev>
References: <42240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42240/commits/59f5a3efb4895b5e0ce2109ba6fa71b5f38e5f11
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/mill/default.nix     | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/mill/default.nix

diff --git a/pkgs/development/tools/build-managers/mill/default.nix b/pkgs/development/tools/build-managers/mill/default.nix
new file mode 100644
index 000000000000..10b38f7df29d
--- /dev/null
+++ b/pkgs/development/tools/build-managers/mill/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, lib, fetchurl, makeWrapper, jre, gnused }:
+
+stdenv.mkDerivation rec {
+  name = "mill-${version}";
+  version = "0.2.2";
+
+   src = fetchurl {
+     url = "https://github.com/lihaoyi/mill/releases/download/${version}/${version}";
+     sha256 = "15fssc1d8vdwm6hnd74zdf98mg3f8yfba19ji83vwpgv7vynwkqi";
+  };
+
+  propagatedBuildInputs = [ jre ] ;
+  buildInputs = [ makeWrapper gnused ] ;
+
+  phases = "installPhase";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ${src} $out/bin/mill
+    chmod +x $out/bin/mill
+    ${gnused}/bin/sed -i '0,/java/{s|java|${jre}/bin/java|}' $out/bin/mill
+    ${gnused}/bin/sed -i '0,/mill.MillMain/{s|mill.MillMain|mill.MillMain --no-remote-logging|}' $out/bin/mill
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = http://www.lihaoyi.com/mill;
+    license = licenses.mit;
+    description = "A build tool for Scala, Java and more";
+    maintainers = with maintainers; [ ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd778deea95d..953d182eb465 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8399,6 +8399,8 @@ with pkgs;
 
   sbt-extras = callPackage ../development/tools/build-managers/sbt-extras { };
 
+  mill = callPackage ../development/tools/build-managers/mill { };
+
   shallot = callPackage ../tools/misc/shallot { };
 
   shards = callPackage ../development/tools/build-managers/shards { };

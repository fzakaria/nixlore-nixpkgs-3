From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] logstash: 7.17.27 -> 8.19.25
Date: Sat, 30 May 2026 12:43:27 +0000
Message-ID: <525946.patch.8d9f0dc01c68@nixpkgs.nixlore.dev>
In-Reply-To: <525946@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946/commits/8d9f0dc01c687d6505fc726d78130a6806e977b9
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: cinereal <cinereal@riseup.net>
Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_017HyDVPqU9bvNVjMiv6yPnV
---
 pkgs/by-name/lo/logstash8/package.nix |  7 +++
 pkgs/tools/misc/logstash/7.x.nix      | 80 ---------------------------
 pkgs/top-level/all-packages.nix       | 11 +---
 3 files changed, 8 insertions(+), 90 deletions(-)
 delete mode 100644 pkgs/tools/misc/logstash/7.x.nix

diff --git a/pkgs/by-name/lo/logstash8/package.nix b/pkgs/by-name/lo/logstash8/package.nix
index 6568bdfee052..7e262a05d22a 100644
--- a/pkgs/by-name/lo/logstash8/package.nix
+++ b/pkgs/by-name/lo/logstash8/package.nix
@@ -6,6 +6,7 @@
   bash,
   coreutils,
   gnused,
+  nixosTests,
   jre_headless,
   versionCheckHook,
 }:
@@ -77,6 +78,12 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
+  passthru = {
+    tests = {
+      elk = nixosTests.elk.ELK-8;
+    };
+  };
+
   meta = {
     description = "Data pipeline that helps you process logs and other event data from a variety of systems";
     homepage = "https://www.elastic.co/products/logstash";
diff --git a/pkgs/tools/misc/logstash/7.x.nix b/pkgs/tools/misc/logstash/7.x.nix
deleted file mode 100644
index c7475a74f9c9..000000000000
--- a/pkgs/tools/misc/logstash/7.x.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  elk7Version,
-  enableUnfree ? true,
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  jre,
-}:
-
-let
-  info = lib.splitString "-" stdenv.hostPlatform.system;
-  arch = lib.elemAt info 0;
-  plat = lib.elemAt info 1;
-  hashes =
-    if enableUnfree then
-      {
-        x86_64-linux = "sha512-9JzopnY43Osoy4/0G9gxJYlbCl1a9Qy2pL4GL1uyjJ3uSNoOskEBhhsqLp9BhtJXOaquuRDgbJnXhbBrlE0rKg==";
-        aarch64-linux = "sha512-V2Nt/lup4ofgoMqpAH3OHF8Fp0PvC1M8nl6sCKmTf+ZXQYHNjAJkJwGJwHeQQ0L/348JHyCkeWL43dS7Jr6ZJQ==";
-      }
-    else
-      {
-        x86_64-linux = "sha512-L11ZUdXC8VDiSEVDBMous2OaMlAFgvkQ+eDbmbA9r/sDIXY8W7dx3jgPNXoorDtatTemwy8aXw1XJGaVmj4T3Q==";
-        aarch64-linux = "sha512-iVft0kZYhvFJ1NKCfdePhRxDljPTwV+3G7wV94iykYISgLTVoehzDTMdxUyfK/mmQhu3hmmHbVpw1jXjTrS7ng==";
-      };
-  this = stdenv.mkDerivation rec {
-    version = elk7Version;
-    pname = "logstash${lib.optionalString (!enableUnfree) "-oss"}";
-
-    src = fetchurl {
-      url = "https://artifacts.elastic.co/downloads/logstash/${pname}-${version}-${plat}-${arch}.tar.gz";
-      hash = hashes.${stdenv.hostPlatform.system} or (throw "Unknown architecture");
-    };
-
-    dontBuild = true;
-    dontPatchELF = true;
-    dontStrip = true;
-    dontPatchShebangs = true;
-
-    nativeBuildInputs = [
-      makeWrapper
-    ];
-
-    buildInputs = [
-      jre
-    ];
-
-    installPhase = ''
-      runHook preInstall
-      mkdir -p $out
-      cp -r {Gemfile*,modules,vendor,lib,bin,config,data,logstash-core,logstash-core-plugin-api} $out
-
-      patchShebangs $out/bin/logstash
-      patchShebangs $out/bin/logstash-plugin
-
-      wrapProgram $out/bin/logstash \
-         --set JAVA_HOME "${jre}"
-
-      wrapProgram $out/bin/logstash-plugin \
-         --set JAVA_HOME "${jre}"
-      runHook postInstall
-    '';
-
-    meta = {
-      description = "Logstash is a data pipeline that helps you process logs and other event data from a variety of systems";
-      homepage = "https://www.elastic.co/products/logstash";
-      sourceProvenance = with lib.sourceTypes; [
-        fromSource
-        binaryBytecode # source bundles dependencies as jars
-        binaryNativeCode # bundled jruby includes native code
-      ];
-      license = if enableUnfree then lib.licenses.elastic20 else lib.licenses.asl20;
-      platforms = lib.platforms.unix;
-      maintainers = with lib.maintainers; [
-        basvandijk
-      ];
-    };
-  };
-in
-this
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f71e5f9ec0b7..5ed07b656549 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2076,16 +2076,7 @@ with pkgs;
 
   logseq = logseq-og;
 
-  logstash7 = callPackage ../tools/misc/logstash/7.x.nix {
-    # https://www.elastic.co/support/matrix#logstash-and-jvm
-    jre = jdk11_headless;
-  };
-  logstash7-oss = callPackage ../tools/misc/logstash/7.x.nix {
-    enableUnfree = false;
-    # https://www.elastic.co/support/matrix#logstash-and-jvm
-    jre = jdk11_headless;
-  };
-  logstash = logstash7;
+  logstash = logstash8;
 
   matrix-synapse-plugins = recurseIntoAttrs matrix-synapse-unwrapped.plugins;
 

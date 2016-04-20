From: "Eric Merritt" <eric@merritt.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] relx-exe: init at 3.18.0
Date: Wed, 20 Apr 2016 21:11:19 +0000
Message-ID: <14858.patch.8d3d0a1ca97c@nixpkgs.nixlore.dev>
In-Reply-To: <14858@nixpkgs.nixlore.dev>
References: <14858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14858/commits/8d3d0a1ca97cae40bde9e0b92d9c6a99c233e38c
X-GitHub-Login: ericbmerritt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds an executable version of the relx library to the system.
---
 .../tools/erlang/relx-exe/default.nix         | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 2 files changed, 41 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/tools/erlang/relx-exe/default.nix

diff --git a/pkgs/development/tools/erlang/relx-exe/default.nix b/pkgs/development/tools/erlang/relx-exe/default.nix
new file mode 100644
index 000000000000..8b2bee8ad4fc
--- /dev/null
+++ b/pkgs/development/tools/erlang/relx-exe/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, beamPackages, makeWrapper, fetchHex, erlang }:
+  beamPackages.buildRebar3 {
+    name = "relx-exe";
+    version = "3.18.0";
+    src = fetchHex {
+      pkg = "relx";
+      version = "3.18.0";
+      sha256 =
+        "e76e0446b8d1b113f2b7dcc713f032ccdf1dbda33d76edfeb19c2b6b686dcad7";
+    };
+
+    buildInputs = [ makeWrapper erlang ];
+
+    beamDeps  = with beamPackages; [
+      providers_1_6_0
+      getopt_0_8_2
+      erlware_commons_0_19_0
+      cf_0_2_1
+      bbmustache_1_0_4
+    ];
+
+    postBuild = ''
+      HOME=. rebar3 escriptize
+    '';
+
+    postInstall = ''
+      mkdir -p "$out/bin"
+      cp -r "_build/default/bin/relx" "$out/bin/relx"
+    '';
+
+    meta = {
+      description = "Executable command for Relx";
+      license = stdenv.lib.licenses.asl20;
+      homepage = "https://github.com/erlware/relx";
+      maintainers = with stdenv.lib.maintainers; [ ericbmerritt ];
+    };
+
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ec5d3f1323e..02a1721ab178 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5319,7 +5319,9 @@ in
   hex2nix = beamPackages.callPackage ../development/tools/erlang/hex2nix { };
   cuter = callPackage ../development/tools/erlang/cuter { };
 
-  elixir = callPackage ../development/interpreters/elixir { };
+  relxExe = callPackage ../development/tools/erlang/relx-exe {};
+
+  elixir = callPackage ../development/interpreters/elixir { debugInfo = true; };
 
   groovy = callPackage ../development/interpreters/groovy { };
 

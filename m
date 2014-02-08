From: "Tristan Sloughter" <t@crashfast.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add erlangpackages for creating generic erlang packages
Date: Sat, 08 Feb 2014 20:56:11 +0000
Message-ID: <1710.patch.dc038442d9bc@nixpkgs.nixlore.dev>
In-Reply-To: <1710@nixpkgs.nixlore.dev>
References: <1710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1710/commits/dc038442d9bc420b9b1b65c304da672ead6887ba
X-GitHub-Login: tsloughter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../erlang-modules/generic/default.nix        | 58 +++++++++++++++++++
 pkgs/top-level/erlang-packages.nix            | 45 ++++++++++++++
 2 files changed, 103 insertions(+)
 create mode 100644 pkgs/development/erlang-modules/generic/default.nix
 create mode 100644 pkgs/top-level/erlang-packages.nix

diff --git a/pkgs/development/erlang-modules/generic/default.nix b/pkgs/development/erlang-modules/generic/default.nix
new file mode 100644
index 000000000000..9ef139ae6fb7
--- /dev/null
+++ b/pkgs/development/erlang-modules/generic/default.nix
@@ -0,0 +1,58 @@
+/* This function provides a generic Erlang package builder. */
+
+{ erlang, rebar }:
+
+{ name
+
+, buildInputs ? [rebar]
+
+, installCommand ? 
+    ''
+      cp -R ebin $out/lib/$name
+    ''
+
+, buildPhase ?     
+    ''
+	rebar compile
+    ''
+
+, doCheck ? false
+
+, preInstall ? ""
+, postInstall ? ""
+
+, meta ? {}
+
+, ... } @ attrs:
+
+# Keep extra attributes from ATTR, e.g., `patchPhase', etc.
+erlang.stdenv.mkDerivation (attrs // {
+  inherit doCheck buildPhase;
+
+  name = name;
+
+  # default to erlang's platforms and add maintainer(s) to every
+  # package
+  meta = {
+    platforms = erlang.meta.platforms;
+  } // meta // {
+    maintainers = (meta.maintainers or []) ++ [ ];
+  };
+
+  # checkPhase after installPhase to run tests on installed packages
+  phases = "unpackPhase buildPhase installPhase";
+
+  buildInputs = [ erlang ] ++ buildInputs;
+
+  installPhase = preInstall + ''
+
+    echo "$name"
+    mkdir -p "$out/lib/$name"
+
+    echo "installing ${name}..."
+    ERL_LIBS="$out/lib/:$ERL_LIBS"
+    ${installCommand}
+
+    ${postInstall}
+    '';
+})
diff --git a/pkgs/top-level/erlang-packages.nix b/pkgs/top-level/erlang-packages.nix
new file mode 100644
index 000000000000..e965dddc81f4
--- /dev/null
+++ b/pkgs/top-level/erlang-packages.nix
@@ -0,0 +1,45 @@
+{ pkgs, erlang, lowPrio }:
+
+let
+
+erlangPackages = modules // {
+  inherit pkgs erlang;
+  inherit (pkgs) stdenv fetchurl;
+  self = erlangPackages;
+} // rec {
+
+  inherit erlang;
+  inherit (pkgs) fetchurl fetchsvn fetchgit stdenv;
+
+  # helpers
+
+  callPackage = pkgs.lib.callPackageWith (pkgs // erlangPackages);
+
+  buildInputs = [
+
+  ];
+
+  buildErlangPackage = import ../development/erlang-modules/generic {
+    inherit (pkgs) rebar;
+    inherit erlang;
+  };
+
+  nixpart = callPackage ../tools/filesystems/nixpart { };
+
+  # packages defined here
+
+  heroku_crashdumps = buildErlangPackage {
+
+  name = "heroku_crashdumps-0.1.0";
+  src = fetchurl {
+    url = https://github.com/heroku/heroku_crashdumps/archive/0.1.0.tar.gz;
+    md5 = "0cf27cf738ef2679b0a5e17b34fa5528";
+  };
+
+  meta = {
+    description = "";
+    license = "MIT";
+  };
+
+  };
+}; in erlangPackages
\ No newline at end of file

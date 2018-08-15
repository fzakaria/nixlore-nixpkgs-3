From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] slack-cli: remove wrapper package
Date: Wed, 15 Aug 2018 08:58:00 +0000
Message-ID: <45055.patch.026f49e28c53@nixpkgs.nixlore.dev>
In-Reply-To: <45055@nixpkgs.nixlore.dev>
References: <45055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45055/commits/026f49e28c535ad04a54d689c773275a7ab99f9f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/slack-cli/default.nix | 56 +++++++++++++--------
 pkgs/tools/networking/slack-cli/wrapper.nix | 21 --------
 pkgs/top-level/all-packages.nix             |  4 +-
 3 files changed, 36 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/tools/networking/slack-cli/wrapper.nix

diff --git a/pkgs/tools/networking/slack-cli/default.nix b/pkgs/tools/networking/slack-cli/default.nix
index 24d827824661..dc8b25d868c8 100644
--- a/pkgs/tools/networking/slack-cli/default.nix
+++ b/pkgs/tools/networking/slack-cli/default.nix
@@ -5,29 +5,43 @@
 # for token storage, except that it would make the Nix package inconsistent with
 # upstream and other distributions.
 
-{ stdenv, fetchFromGitHub }:
+{ stdenv, lib, writeShellScriptBin, fetchFromGitHub, curl, jq }:
 
-stdenv.mkDerivation rec {
-  name = "slack-cli-${version}";
-  version = "0.18.0";
+let
+  wrapper = writeShellScriptBin "slack" ''
+    [ "$1" = "init" -a -z "$SLACK_CLI_TOKEN" ] && cat >&2 <<-'MESSAGE'
+    WARNING: slack-cli must be configured using the SLACK_CLI_TOKEN environment
+    variable. Using `slack init` will not work because it tries to write to the
+    Nix store.
 
-  src = fetchFromGitHub {
-    owner = "rockymadden";
-    repo = "slack-cli";
-    rev = "v${version}";
-    sha256 = "022yr3cpfg0v7cxi62zzk08vp0l3w851qpfh6amyfgjiynnfyddl";
-  };
+    MESSAGE
 
-  dontBuild = true;
-
-  installPhase = ''
-    mkdir -p "$out/bin"
-    cp src/slack "$out/bin"
+    export PATH=${lib.makeBinPath [ curl jq ]}:"$PATH"
+    exec "$(dirname "$0")/.slack-wrapped" "$@"
   '';
 
-  meta = {
-    license = stdenv.lib.licenses.mit;
-    maintainers = [ stdenv.lib.maintainers.qyliss ];
-    platforms = stdenv.lib.platforms.unix;
-  };
-}
+in stdenv.mkDerivation rec {
+    name = "slack-cli-${version}";
+    version = "0.18.0";
+
+    src = fetchFromGitHub {
+      owner = "rockymadden";
+      repo = "slack-cli";
+      rev = "v${version}";
+      sha256 = "022yr3cpfg0v7cxi62zzk08vp0l3w851qpfh6amyfgjiynnfyddl";
+    };
+
+    dontBuild = true;
+
+    installPhase = ''
+      mkdir -p "$out/bin"
+      cp src/slack "$out/bin/.slack-wrapped"
+      ln -s ${wrapper}/bin/slack "$out/bin/slack"
+    '';
+
+    meta = {
+      license = lib.licenses.mit;
+      maintainers = [ lib.maintainers.qyliss ];
+      platforms = lib.platforms.unix;
+    };
+  }
diff --git a/pkgs/tools/networking/slack-cli/wrapper.nix b/pkgs/tools/networking/slack-cli/wrapper.nix
deleted file mode 100644
index f31553bda37f..000000000000
--- a/pkgs/tools/networking/slack-cli/wrapper.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ lib, writeShellScriptBin, curl, jq }:
-
-slack-cli:
-
-(writeShellScriptBin "slack" ''
-  [ "$1" = "init" -a -z "$SLACK_CLI_TOKEN" ] && cat >&2 <<-'MESSAGE'
-  WARNING: slack-cli must be configured using the SLACK_CLI_TOKEN environment
-  variable. Using `slack init` will not work because it tries to write to the
-  Nix store.
-
-  MESSAGE
-
-  export PATH=${lib.makeBinPath [ curl jq ]}:"$PATH"
-  exec ${slack-cli}/bin/slack "$@"
-'') // {
-  unwrapped = slack-cli;
-
-  meta = slack-cli.meta;
-  name = slack-cli.name;
-  version = slack-cli.version;
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f53b144cee9d..c2f1f212a520 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16695,9 +16695,7 @@ with pkgs;
 
   slack = callPackage ../applications/networking/instant-messengers/slack { };
 
-  wrapSlackCli = callPackage ../tools/networking/slack-cli/wrapper.nix { };
-  slack-cli-unwrapped = callPackage ../tools/networking/slack-cli { };
-  slack-cli = wrapSlackCli slack-cli-unwrapped;
+  slack-cli = callPackage ../tools/networking/slack-cli { };
 
   singularity = callPackage ../applications/virtualization/singularity { };
 

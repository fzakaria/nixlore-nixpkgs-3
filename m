From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] slack-cli: warn when not using SLACK_CLI_TOKEN
Date: Wed, 15 Aug 2018 08:57:58 +0000
Message-ID: <45055.patch.e276965a1626@nixpkgs.nixlore.dev>
In-Reply-To: <45055@nixpkgs.nixlore.dev>
References: <45055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45055/commits/e276965a1626f4f8d4e033b3e256e0e14156b862
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/slack-cli/default.nix | 14 +++++++-------
 pkgs/tools/networking/slack-cli/wrapper.nix | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix             |  4 +++-
 3 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/tools/networking/slack-cli/wrapper.nix

diff --git a/pkgs/tools/networking/slack-cli/default.nix b/pkgs/tools/networking/slack-cli/default.nix
index 2e20fbe2c3c9..ac7d0d4175c9 100644
--- a/pkgs/tools/networking/slack-cli/default.nix
+++ b/pkgs/tools/networking/slack-cli/default.nix
@@ -1,8 +1,11 @@
-# slack-cli must be configured using the SLACK_CLI_TOKEN environment
-# variable. Using `slack init` will not work because it tries to write
-# to the Nix store.
+# slack-cli must be configured using the SLACK_CLI_TOKEN environment variable.
+# Using `slack init` will not work because it tries to write to the Nix store.
+#
+# There is no reason that we couldn't change the file path that slack-cli uses
+# for token storage, except that it would make the Nix package inconsistent with
+# upstream and other distributions.
 
-{ stdenv, lib, fetchFromGitHub, makeWrapper, curl, jq }:
+{ stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
   name = "slack-cli-${version}";
@@ -15,13 +18,10 @@ stdenv.mkDerivation rec {
     sha256 = "022yr3cpfg0v7cxi62zzk08vp0l3w851qpfh6amyfgjiynnfyddl";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
-
   dontBuild = true;
 
   installPhase = ''
     mkdir -p "$out/bin"
     cp src/slack "$out/bin"
-    wrapProgram "$out/bin/slack" --prefix PATH : ${lib.makeBinPath [ curl jq ]}
   '';
 }
diff --git a/pkgs/tools/networking/slack-cli/wrapper.nix b/pkgs/tools/networking/slack-cli/wrapper.nix
new file mode 100644
index 000000000000..3612aaa137ee
--- /dev/null
+++ b/pkgs/tools/networking/slack-cli/wrapper.nix
@@ -0,0 +1,15 @@
+{ lib, writeShellScriptBin, curl, jq }:
+
+slack-cli:
+
+writeShellScriptBin "slack" ''
+  [ "$1" = "init" -a -z "$SLACK_CLI_TOKEN" ] && cat >&2 <<-'MESSAGE'
+  WARNING: slack-cli must be configured using the SLACK_CLI_TOKEN environment
+  variable. Using `slack init` will not work because it tries to write to the
+  Nix store.
+
+  MESSAGE
+
+  export PATH=${lib.makeBinPath [ curl jq ]}:"$PATH"
+  exec ${slack-cli}/bin/slack "$@"
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c2f1f212a520..f53b144cee9d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16695,7 +16695,9 @@ with pkgs;
 
   slack = callPackage ../applications/networking/instant-messengers/slack { };
 
-  slack-cli = callPackage ../tools/networking/slack-cli { };
+  wrapSlackCli = callPackage ../tools/networking/slack-cli/wrapper.nix { };
+  slack-cli-unwrapped = callPackage ../tools/networking/slack-cli { };
+  slack-cli = wrapSlackCli slack-cli-unwrapped;
 
   singularity = callPackage ../applications/virtualization/singularity { };
 

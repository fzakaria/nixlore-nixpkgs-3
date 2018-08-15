From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] slack-cli: add metadata
Date: Wed, 15 Aug 2018 08:57:59 +0000
Message-ID: <45055.patch.0a57de6f5b13@nixpkgs.nixlore.dev>
In-Reply-To: <45055@nixpkgs.nixlore.dev>
References: <45055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45055/commits/0a57de6f5b138ab99bfb72efae742a715f46c46e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix             |  5 +++++
 pkgs/tools/networking/slack-cli/default.nix |  6 ++++++
 pkgs/tools/networking/slack-cli/wrapper.nix | 10 ++++++++--
 3 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6daea45524ac..8b6a6318326f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3247,6 +3247,11 @@
     github = "qoelet";
     name = "Kenny Shen";
   };
+  qyliss = {
+    email = "hi@alyssa.is";
+    github = "alyssais";
+    name = "Alyssa Ross";
+  };
   ragge = {
     email = "r.dahlen@gmail.com";
     github = "ragnard";
diff --git a/pkgs/tools/networking/slack-cli/default.nix b/pkgs/tools/networking/slack-cli/default.nix
index ac7d0d4175c9..24d827824661 100644
--- a/pkgs/tools/networking/slack-cli/default.nix
+++ b/pkgs/tools/networking/slack-cli/default.nix
@@ -24,4 +24,10 @@ stdenv.mkDerivation rec {
     mkdir -p "$out/bin"
     cp src/slack "$out/bin"
   '';
+
+  meta = {
+    license = stdenv.lib.licenses.mit;
+    maintainers = [ stdenv.lib.maintainers.qyliss ];
+    platforms = stdenv.lib.platforms.unix;
+  };
 }
diff --git a/pkgs/tools/networking/slack-cli/wrapper.nix b/pkgs/tools/networking/slack-cli/wrapper.nix
index 3612aaa137ee..f31553bda37f 100644
--- a/pkgs/tools/networking/slack-cli/wrapper.nix
+++ b/pkgs/tools/networking/slack-cli/wrapper.nix
@@ -2,7 +2,7 @@
 
 slack-cli:
 
-writeShellScriptBin "slack" ''
+(writeShellScriptBin "slack" ''
   [ "$1" = "init" -a -z "$SLACK_CLI_TOKEN" ] && cat >&2 <<-'MESSAGE'
   WARNING: slack-cli must be configured using the SLACK_CLI_TOKEN environment
   variable. Using `slack init` will not work because it tries to write to the
@@ -12,4 +12,10 @@ writeShellScriptBin "slack" ''
 
   export PATH=${lib.makeBinPath [ curl jq ]}:"$PATH"
   exec ${slack-cli}/bin/slack "$@"
-''
+'') // {
+  unwrapped = slack-cli;
+
+  meta = slack-cli.meta;
+  name = slack-cli.name;
+  version = slack-cli.version;
+}

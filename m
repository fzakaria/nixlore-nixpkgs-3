From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/45] t3code: bake T3 Connect public identifiers into the web client
Date: Sat, 08 Aug 2026 19:58:37 +0000
Message-ID: <550583.patch.20bca3d6afb9@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/20bca3d6afb99274a3eb66ab5b5d846e9ba86efb
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retain the public production identifiers on the current 0.1.17 nixpkgs package.

Assisted-by: ChatGPT (GPT-6)
Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/t3/t3code/package.nix   | 4 +++-
 pkgs/by-name/t3/t3code/unwrapped.nix | 5 +++++
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index 7c4a4143df4b..6a3285caa862 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -6,6 +6,7 @@
   cloudflared,
   symlinkJoin,
   makeBinaryWrapper,
+  xdg-utils,
   enableAzureDevOps ? false,
   azure-cli,
   azure-cli-extensions,
@@ -51,7 +52,8 @@ let
     if browser ? browser then "${browser.browser}/libexec/chromium/chromium" else lib.getExe browser;
 
   runtimePackages =
-    lib.optionals enableAzureDevOps [
+    lib.optionals stdenv.hostPlatform.isLinux [ xdg-utils ]
+    ++ lib.optionals enableAzureDevOps [
       (azure-cli.withExtensions [ azure-cli-extensions.azure-devops ])
     ]
     ++ lib.optionals enableBitbucket [ bitbucket-cli ]
diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 9d364c58d63c..dacb53685812 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -66,6 +66,11 @@ stdenv.mkDerivation (
 
     patches = lib.optional stdenv.hostPlatform.isLinux ./use-system-browser.patch;
 
+    postPatch = ''
+      # The public identifiers are baked into the web client at build time.
+      cp .env.example .env
+    '';
+
     nativeBuildInputs = [
       installShellFiles
       jq

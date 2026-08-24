From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t3code: bake T3 Connect public identifiers into the web client
Date: Mon, 24 Aug 2026 02:05:23 +0000
Message-ID: <555921.patch.87a8ba61646e@nixpkgs.nixlore.dev>
In-Reply-To: <555921@nixpkgs.nixlore.dev>
References: <555921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555921/commits/87a8ba61646edbc3028d7d9a43bf9fe8784f99a7
X-GitHub-Login: repparw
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

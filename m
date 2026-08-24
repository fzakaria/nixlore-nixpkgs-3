From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] t3code: bake T3 Connect public identifiers into the web client
Date: Mon, 24 Aug 2026 02:05:23 +0000
Message-ID: <555921.patch.2ed1bb01a922@nixpkgs.nixlore.dev>
In-Reply-To: <555921@nixpkgs.nixlore.dev>
References: <555921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555921/commits/2ed1bb01a922ab96369e0ffec1014248646affae
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260824020523.Az65i0RD4y-1MzBcrl-39SI9RYnJL8REnHgUkfCcw7Q@z>

Retain the public production identifiers on the current 0.1.17 nixpkgs package.

The 0.1.17 packaging already registers the t3code:// scheme handler and sets the desktop launcher path. This adds the build-time public identifiers and puts desktop-file-utils and xdg-utils on the wrapped programs' PATH on Linux.

Assisted-by: ChatGPT (GPT-6)
---
 pkgs/by-name/t3/t3code/package.nix   | 11 +++++++++++
 pkgs/by-name/t3/t3code/unwrapped.nix |  5 +++++
 2 files changed, 16 insertions(+)

diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
index 7c4a4143df4b..6f409152ceb1 100644
--- a/pkgs/by-name/t3/t3code/package.nix
+++ b/pkgs/by-name/t3/t3code/package.nix
@@ -4,8 +4,10 @@
   callPackage,
   chromium,
   cloudflared,
+  desktop-file-utils,
   symlinkJoin,
   makeBinaryWrapper,
+  xdg-utils,
   enableAzureDevOps ? false,
   azure-cli,
   azure-cli-extensions,
@@ -96,6 +98,15 @@ let
       "--set-default"
       "T3CODE_BROWSER_APPARMOR_PATH"
       browserAppArmorPath
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      "--prefix"
+      "PATH"
+      ":"
+      (lib.makeBinPath [
+        desktop-file-utils
+        xdg-utils
+      ])
     ];
 
 in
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

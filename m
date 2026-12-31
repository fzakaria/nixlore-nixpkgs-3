From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] swaylock-plugin: enable version check
Date: Thu, 31 Dec 2026 11:24:44 +0000
Message-ID: <609787.patch.49ff765f1cf4@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/49ff765f1cf45c927d9601dc0613dae8d9d8a171
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112444.mvaRCKd_Y41dWm7t7YUqq-G9LY-OzOP8HDbV5G3GVoQ@z>

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I0d7bd108a215aac46d3913126e70ff926a6a6964
---
 pkgs/by-name/sw/swaylock-plugin/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swaylock-plugin/package.nix b/pkgs/by-name/sw/swaylock-plugin/package.nix
index 7b3b64913936..7a86dad3a8f3 100644
--- a/pkgs/by-name/sw/swaylock-plugin/package.nix
+++ b/pkgs/by-name/sw/swaylock-plugin/package.nix
@@ -33,9 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
   depsBuildBuild = [ pkg-config ];
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
   nativeBuildInputs = [
     makeWrapper
     meson

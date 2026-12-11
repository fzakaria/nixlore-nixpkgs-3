From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] intel-lpmd: 0.1.0-unstable-2026-09-23 -> 0.1.1
Date: Fri, 11 Dec 2026 03:49:50 +0000
Message-ID: <600612.patch.e2099e4e71d8@nixpkgs.nixlore.dev>
In-Reply-To: <600612@nixpkgs.nixlore.dev>
References: <600612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600612/commits/e2099e4e71d84a80cbcc4752142c23bbce8f035d
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-lpmd/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/intel-lpmd/package.nix b/pkgs/by-name/in/intel-lpmd/package.nix
index dbc77518cce0..89720b89dba6 100644
--- a/pkgs/by-name/in/intel-lpmd/package.nix
+++ b/pkgs/by-name/in/intel-lpmd/package.nix
@@ -11,6 +11,8 @@
   systemdLibs,
   upower,
   coreutils,
+  versionCheckHook,
+  nix-update-script,
   configDirPrefix ? "/etc",
 }:
 let
@@ -18,13 +20,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "intel-lpmd";
-  version = "0.1.0-unstable-2026-09-23";
+  version = "0.1.1";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "intel-lpmd";
-    rev = "9bf8b8de3ed11c301817814fef79b3161e6294b6";
-    hash = "sha256-mCR7ZGk79Hnl2zp8ywHSbi5Fk1ofNfsDt2joF61aHko=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3E5HJdUlpTYlB7wlfYVUaeI6xdClYuB+v4BeaATnwDQ=";
   };
 
   strictDeps = true;
@@ -60,6 +62,11 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/intel/intel-lpmd";
     description = "Daemon that optimizes active idle power on Intel CPUs";

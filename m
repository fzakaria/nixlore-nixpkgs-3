From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] dux-calendar: 2.1.2 -> 2.2.0
Date: Fri, 18 Dec 2026 12:37:05 +0000
Message-ID: <604193.patch.7d691f71290f@nixpkgs.nixlore.dev>
In-Reply-To: <604193@nixpkgs.nixlore.dev>
References: <604193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604193/commits/7d691f71290f79b01f9e3e52534b20479abad75e
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218123705.vX_aKeTb4afHzYwnx1I6D7SqST3rDLd9EtgBxe7E30w@z>

---
 pkgs/by-name/du/dux-calendar/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/du/dux-calendar/package.nix b/pkgs/by-name/du/dux-calendar/package.nix
index 489025e89426..002fde4cd0b7 100644
--- a/pkgs/by-name/du/dux-calendar/package.nix
+++ b/pkgs/by-name/du/dux-calendar/package.nix
@@ -1,15 +1,17 @@
 {
   lib,
   buildGo127Module,
+  dux-qt-runtime,
   fetchFromGitHub,
   installShellFiles,
+  makeWrapper,
   nix-update-script,
   stdenv,
 }:
 
 buildGo127Module (finalAttrs: {
   pname = "dux-calendar";
-  version = "2.1.2";
+  version = "2.2.0";
 
   __structuredAttrs = true;
 
@@ -18,21 +20,21 @@ buildGo127Module (finalAttrs: {
     repo = "dux-calendar";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-8S/mHD5H7n/8ByHEjnOkMXIGoV77QdKM2TuLQZK5lIs=";
+    hash = "sha256-prIE67nZ37QQ+eYqHZDR3IVB3yqjKSbGnVilMsLhYVU=";
   };
 
   modRoot = "core";
 
-  vendorHash = "sha256-JT6mHK52mIJh4lzVWYVpqNY2S2oeinSWBIKaI3TiY34=";
+  vendorHash = "sha256-N15SmKrJABfSvU4kfw9bhw7Jh9eQ9KafdHWxQ71wG6s=";
 
   subPackages = [ "cmd/dcal" ];
 
-  # Embeds the quickshell UI into the binary, as upstream's Makefile does for
+  # Embeds the QML UI into the binary, as upstream's Makefile does for
   # releases. Untagged builds carry no UI and require an external shell dir.
   tags = [ "withshell" ];
 
   postPatch = ''
-    make -C core sync-shell
+    make -C core QTRUNTIME=0 sync-shell
   '';
 
   ldflags = [
@@ -41,9 +43,14 @@ buildGo127Module (finalAttrs: {
     "-X main.Version=${finalAttrs.version}"
   ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+  ];
 
   postInstall = ''
+    ${dux-qt-runtime.wrapDuxApp { program = "dcal"; }}
+
     install -Dm644 $src/assets/dev.duxlabs.calendar.desktop \
       $out/share/applications/dev.duxlabs.calendar.desktop
     install -Dm644 $src/assets/dev.duxlabs.calendar.svg \

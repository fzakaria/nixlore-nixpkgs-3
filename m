From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] filebeat8: build with journald support
Date: Sat, 30 May 2026 12:43:25 +0000
Message-ID: <525946.patch.3b088211dc5a@nixpkgs.nixlore.dev>
In-Reply-To: <525946@nixpkgs.nixlore.dev>
References: <525946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525946/commits/3b088211dc5a05bbe35a1ef6377e61f87465f237
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The journald input of `services.filebeat` needs this. Journald support
is only built where `systemdLibs` is available, so Darwin builds stay
the same.

Signed-off-by: cinereal <cinereal@riseup.net>
Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_017HyDVPqU9bvNVjMiv6yPnV
---
 pkgs/by-name/fi/filebeat8/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/fi/filebeat8/package.nix b/pkgs/by-name/fi/filebeat8/package.nix
index 5510c22a0091..dd575b0c1ac9 100644
--- a/pkgs/by-name/fi/filebeat8/package.nix
+++ b/pkgs/by-name/fi/filebeat8/package.nix
@@ -1,15 +1,20 @@
 {
   lib,
+  stdenv,
   buildGoModule,
   fetchFromGitHub,
+  systemdLibs,
   versionCheckHook,
   nix-update-script,
+  withJournald ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "filebeat";
   version = "8.19.26";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "elastic";
     repo = "beats";
@@ -23,6 +28,13 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "filebeat" ];
 
+  buildInputs = lib.optionals withJournald [ systemdLibs ];
+  tags = lib.optionals withJournald [ "withjournald" ];
+
+  postFixup = lib.optionalString withJournald ''
+    patchelf --set-rpath ${lib.makeLibraryPath [ (lib.getLib systemdLibs) ]} "$out/bin/filebeat"
+  '';
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];

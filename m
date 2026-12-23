From: "Bernard Fortz" <bernard.fortz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mixxx: 2.5.6 -> 2.6.1
Date: Wed, 23 Dec 2026 19:33:11 +0000
Message-ID: <606591.patch.eaceda5c4095@nixpkgs.nixlore.dev>
In-Reply-To: <606591@nixpkgs.nixlore.dev>
References: <606591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606591/commits/eaceda5c409570542092a54e2f3db31801e07b63
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mixxx/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mixxx/package.nix b/pkgs/by-name/mi/mixxx/package.nix
index c13b5b74a153..1fed0ebb354c 100644
--- a/pkgs/by-name/mi/mixxx/package.nix
+++ b/pkgs/by-name/mi/mixxx/package.nix
@@ -36,6 +36,7 @@
   portaudio,
   portmidi,
   protobuf,
+  python3,
   rubberband,
   serd,
   sord,
@@ -51,13 +52,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mixxx";
-  version = "2.5.6";
+  version = "2.6.1";
 
   src = fetchFromGitHub {
     owner = "mixxxdj";
     repo = "mixxx";
     rev = finalAttrs.version;
-    hash = "sha256-G4jRr6MyXov6j6rtF9Lulk1HmyMXdmPq9JsoY6dyVXU=";
+    hash = "sha256-nlXIxia5FEpL7dgrv+uovbqxe04Z0kyxtLhXv4rI1S4=";
   };
 
   # Should be removed when bumping to 2.6.x
@@ -105,6 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
     portaudio
     portmidi
     protobuf
+    python3
     kdePackages.qt5compat
     kdePackages.qtbase
     kdePackages.qtdeclarative

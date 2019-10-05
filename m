From: "Anton-Latukha" <anton.latukha@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] projectM: add wrapQtAppsHook
Date: Sat, 05 Oct 2019 01:51:40 +0000
Message-ID: <70433.patch.f6cc6f7314e7@nixpkgs.nixlore.dev>
In-Reply-To: <70433@nixpkgs.nixlore.dev>
References: <70433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70433/commits/f6cc6f7314e789395081bafe530dc68868bca582
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/projectm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/audio/projectm/default.nix b/pkgs/applications/audio/projectm/default.nix
index e20d2eb216e8..d686910efb08 100644
--- a/pkgs/applications/audio/projectm/default.nix
+++ b/pkgs/applications/audio/projectm/default.nix
@@ -8,6 +8,8 @@
 , qtdeclarative
 , libpulseaudio
 , glm
+
+, wrapQtAppsHook
 }:
 
 mkDerivation rec {
@@ -33,6 +35,8 @@ mkDerivation rec {
     qtdeclarative
     libpulseaudio
     glm
+
+    wrapQtAppsHook
   ];
 
   configureFlags = [

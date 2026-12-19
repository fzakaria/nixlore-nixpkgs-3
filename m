From: "alsaghir" <ahmedalsaghirxyz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] github-copilot-app: add missing libpulseaudio buildInput
Date: Sat, 19 Dec 2026 21:27:43 +0000
Message-ID: <604806.patch.0cbd6bb96eec@nixpkgs.nixlore.dev>
In-Reply-To: <604806@nixpkgs.nixlore.dev>
References: <604806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604806/commits/0cbd6bb96eec196eb9d8ac0706ccb8d49a0fbeaf
X-GitHub-Login: alsaghir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

autoPatchelfHook fails on libgithub_app_linux_pulse_plugin.so without libpulse.so.0 and libpulse-simple.so.0 in buildInputs.
---
 pkgs/by-name/gi/github-copilot-app/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/github-copilot-app/package.nix b/pkgs/by-name/gi/github-copilot-app/package.nix
index 39f933d432bf..03bd686e580a 100644
--- a/pkgs/by-name/gi/github-copilot-app/package.nix
+++ b/pkgs/by-name/gi/github-copilot-app/package.nix
@@ -20,6 +20,7 @@
   libsoup_3,
   openssl_3_5,
   libayatana-appindicator,
+  libpulseaudio,
 }:
 
 let
@@ -73,6 +74,7 @@ stdenv.mkDerivation {
     libsoup_3
     openssl_3_5
     libayatana-appindicator
+    libpulseaudio
     stdenv.cc.cc.lib
   ];
 

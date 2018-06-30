From: "Tim Engler" <engler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-studio: added libGL as a dependency
Date: Sat, 30 Jun 2018 07:17:35 +0000
Message-ID: <42806.patch.e1eb55deae50@nixpkgs.nixlore.dev>
In-Reply-To: <42806@nixpkgs.nixlore.dev>
References: <42806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42806/commits/e1eb55deae501bfc19b49e39f71a582f6a042603
X-GitHub-Login: redfish64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without it, when starting an android emulator in some cases results in the
cryptic, "KVM is required to run this AVD. Unknown Error"

Fixes #41703
---
 pkgs/applications/editors/android-studio/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index a165fad370ec..8a536bad9c48 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -16,6 +16,7 @@
 , fontconfig
 , freetype
 , libpulseaudio
+, libGL
 , libX11
 , libXext
 , libXi
@@ -97,6 +98,7 @@ let
           # For Android emulator
           libpulseaudio
           libX11
+          libGL
 
           # For GTKLookAndFeel
           gtk2

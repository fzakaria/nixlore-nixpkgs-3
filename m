From: "Anton Schirg" <anton.schirg@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] portaudio: add old 2014 version
Date: Mon, 15 Jan 2018 12:31:07 +0000
Message-ID: <33899.patch.be776435ce59@nixpkgs.nixlore.dev>
In-Reply-To: <33899@nixpkgs.nixlore.dev>
References: <33899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33899/commits/be776435ce59acd981fedf6313829543f978e243
X-GitHub-Login: antonxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed e.g. for lightworks package as there was a breaking ABI change
between portaudio 2014 and 2016
---
 pkgs/top-level/all-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ce3ee5892ad..4cc8d801571d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10532,6 +10532,13 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AudioToolbox AudioUnit CoreAudio CoreServices Carbon;
   };
 
+  portaudio2014 = portaudio.overrideAttrs (oldAttrs: {
+    src = fetchurl {
+      url = http://www.portaudio.com/archives/pa_stable_v19_20140130.tgz;
+      sha256 = "0mwddk4qzybaf85wqfhxqlf0c5im9il8z03rd4n127k8y2jj9q4g";
+    };
+  });
+
   portmidi = callPackage ../development/libraries/portmidi {};
 
   prison = callPackage ../development/libraries/prison { };

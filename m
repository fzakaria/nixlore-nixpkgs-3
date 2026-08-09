From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] qt6.qtsensors: note sensorfw as an unpackaged optional dependency
Date: Sun, 09 Aug 2026 12:12:17 +0000
Message-ID: <550761.patch.a0f7395aa0d8@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/a0f7395aa0d877c154717dcd84b39216a7b3faf5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809121217.oa3n3XtL3AgNbxRfy_KL2ZnAveYAItwxSkvpR_2dO7E@z>

Of the optional dependencies qtsensors looks for, sensorfw is the only one
nixpkgs does not have.
Leave a placeholder in buildInputs so it is clear what is missing rather than
simply absent.
---
 pkgs/development/libraries/qt-6/modules/qtsensors.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtsensors.nix b/pkgs/development/libraries/qt-6/modules/qtsensors.nix
index 888136e3b9ae..908c81cb4249 100644
--- a/pkgs/development/libraries/qt-6/modules/qtsensors.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtsensors.nix
@@ -12,4 +12,9 @@ qtModule {
     qtdeclarative
     qtsvg
   ];
+
+  buildInputs = [
+    # sensorfw # not available in nixpkgs
+  ];
+
 }

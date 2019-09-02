From: "Tadeo Kondrak" <me@tadeo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/x11: add outputClassSections option
Date: Mon, 02 Sep 2019 00:39:18 +0000
Message-ID: <67913.patch.d0b24c216f23@nixpkgs.nixlore.dev>
In-Reply-To: <67913@nixpkgs.nixlore.dev>
References: <67913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67913/commits/d0b24c216f23e97a571a15f6cd269a7ff80e27d2
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xserver.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index c94a06438315..d538c613a3b1 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -223,6 +223,20 @@ in
         description = "Content of additional InputClass sections of the X server configuration file.";
       };
 
+      outputClassSections = mkOption {
+        type = types.listOf types.lines;
+        default = [];
+        example = literalExample ''
+          [ '''
+              Identifier  "Enable TearFree for amdgpu outputs"
+              MatchDriver "amdgpu"
+              Option      "TearFree" "true"
+            '''
+          ]
+        '';
+        description = "Content of additional OutputClass sections of the X server configuration file.";
+      };
+
       modules = mkOption {
         type = types.listOf types.path;
         default = [];
@@ -742,6 +756,12 @@ in
         EndSection
         '')}
 
+        # Additional "OutputClass" sections
+        ${flip concatMapStrings cfg.outputClassSections (outputClassSection: ''
+        Section "OutputClass"
+          ${outputClassSection}
+        EndSection
+        '')}
 
         Section "ServerLayout"
           Identifier "Layout[all]"

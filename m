From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] octave: Add override to build with Qt5.11
Date: Wed, 20 Mar 2019 10:24:50 +0000
Message-ID: <57950.patch.78b6d26c13c7@nixpkgs.nixlore.dev>
In-Reply-To: <57950@nixpkgs.nixlore.dev>
References: <57950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57950/commits/78b6d26c13c7fc05d57e080e7962d8db8892a34f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/top-level/all-packages.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 23cffcdfaf88..34a229722a3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9203,6 +9203,21 @@ in
     openblas = if stdenv.isDarwin then openblasCompat else openblas;
   }));
 
+  octaveQt5Full = let
+    octave = callPackage ../development/interpreters/octave {
+      qt = null;
+      openblas = if stdenv.isDarwin then openblasCompat else openblas;
+      overridePlatforms = ["x86_64-linux" "x86_64-darwin"];
+      suitesparse = null;
+    };
+
+    octaveQt5 = pkgs.lib.overrideDerivation octave (p: {
+      buildInputs       = p.buildInputs ++ (with pkgs.qt511; [ qtbase qtsvg qtscript qttools ]);
+      nativeBuildInputs = with pkgs.qt511; [ qttools ];
+      configureFlags    = p.configureFlags ++ [ "--with-qt=5" ];
+    });
+  in libsForQt511.callPackage octaveQt5 {};
+
   ocropus = callPackage ../applications/misc/ocropus { };
 
   pachyderm = callPackage ../applications/networking/cluster/pachyderm { };

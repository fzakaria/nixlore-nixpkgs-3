From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] octave: Update override to build with Qt5.12
Date: Wed, 20 Mar 2019 10:24:51 +0000
Message-ID: <57950.patch.e0112734a5d5@nixpkgs.nixlore.dev>
In-Reply-To: <57950@nixpkgs.nixlore.dev>
References: <57950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57950/commits/e0112734a5d50afc2757a094966f76e48cb701eb
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/top-level/all-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 34a229722a3b..c35f37559e77 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9212,11 +9212,11 @@ in
     };
 
     octaveQt5 = pkgs.lib.overrideDerivation octave (p: {
-      buildInputs       = p.buildInputs ++ (with pkgs.qt511; [ qtbase qtsvg qtscript qttools ]);
-      nativeBuildInputs = with pkgs.qt511; [ qttools ];
+      buildInputs       = p.buildInputs ++ (with pkgs.qt512; [ qtbase qtsvg qtscript qttools ]);
+      nativeBuildInputs = with pkgs.qt512; [ qttools ];
       configureFlags    = p.configureFlags ++ [ "--with-qt=5" ];
     });
-  in libsForQt511.callPackage octaveQt5 {};
+  in libsForQt512.callPackage octaveQt5 {};
 
   ocropus = callPackage ../applications/misc/ocropus { };
 

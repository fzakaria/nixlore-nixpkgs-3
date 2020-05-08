From: "1000101" <jan.hrnko@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] blockbook: fix go version
Date: Fri, 08 May 2020 17:34:44 +0000
Message-ID: <87284.patch.85bb2d20df38@nixpkgs.nixlore.dev>
In-Reply-To: <87284@nixpkgs.nixlore.dev>
References: <87284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87284/commits/85bb2d20df38b6e3f2804e4ca86f27e9355ae455
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/blockbook/default.nix | 8 +++++++-
 pkgs/top-level/all-packages.nix    | 4 +++-
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/blockbook/default.nix b/pkgs/servers/blockbook/default.nix
index b95c3d41b396..966f7f7ff4c5 100644
--- a/pkgs/servers/blockbook/default.nix
+++ b/pkgs/servers/blockbook/default.nix
@@ -31,6 +31,13 @@ buildGoPackage rec {
 
   nativeBuildInputs = [ pkg-config packr ];
 
+  buildFlagsArray = ''
+    -ldflags=
+       -X blockbook/common.version=${version}
+       -X blockbook/common.gitcommit=${commit}
+       -X blockbook/common.buildDate=unknown
+  '';
+
   preBuild = lib.optionalString stdenv.isDarwin ''
     ulimit -n 8192
   '' + ''
@@ -51,4 +58,3 @@ buildGoPackage rec {
     platforms = platforms.all;
   };
 }
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27c7895c276a..aa05b7062ff1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1183,7 +1183,9 @@ in
 
   blink = libsForQt5.callPackage ../applications/networking/instant-messengers/blink { };
 
-  blockbook = callPackage ../servers/blockbook { };
+  blockbook = callPackage ../servers/blockbook { 
+    buildGoPackage = buildGo113Package;
+  };
 
   blockhash = callPackage ../tools/graphics/blockhash { };
 

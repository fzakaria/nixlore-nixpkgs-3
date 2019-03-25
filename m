From: "Se De" <Sede7473@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Move call to colorls to more apropriate position
Date: Mon, 25 Mar 2019 20:17:36 +0000
Message-ID: <58289.patch.4cedb1a949f7@nixpkgs.nixlore.dev>
In-Reply-To: <58289@nixpkgs.nixlore.dev>
References: <58289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58289/commits/4cedb1a949f7503bbf2b8c3c56e882ff65021915
X-GitHub-Login: SomeDer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8438940b4649..d98931f4886a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -696,6 +696,8 @@ in
 
   cozy = callPackage ../applications/audio/cozy-audiobooks { };
 
+  colorls = callPackage ../tools/misc/colorls {};
+
   deskew = callPackage ../applications/graphics/deskew { };
 
   detect-secrets = python3Packages.callPackage ../development/tools/detect-secrets { };
@@ -23479,5 +23481,4 @@ in
     stdenv = crossLibcStdenv;
   };
 
-  colorls = callPackage ../tools/misc/colorls {};
 }

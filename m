From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] retroarch/cores.nix: use correct license for gw
Date: Sun, 15 Mar 2020 05:57:15 +0000
Message-ID: <82633.patch.ed46adb48bbf@nixpkgs.nixlore.dev>
In-Reply-To: <82633@nixpkgs.nixlore.dev>
References: <82633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82633/commits/ed46adb48bbfadb4641ba26b787dc873986a7c86
X-GitHub-Login: kolbycrouch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be zlib the license, not zlib the package.
---
 pkgs/misc/emulators/retroarch/cores.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
index 63e1db108e73..e055e5a15fae 100644
--- a/pkgs/misc/emulators/retroarch/cores.nix
+++ b/pkgs/misc/emulators/retroarch/cores.nix
@@ -507,7 +507,7 @@ in with stdenv.lib.licenses;
       sha256 = "1jhgfys8hiipvbwq3gc48d7v6wq645d10rbr4w5m6px0fk6csshk";
     };
     description = "Port of Game and Watch to libretro";
-    license = zlib;
+    license = stdenv.lib.licenses.zlib;
     makefile = "Makefile";
   };
 

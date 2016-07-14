From: "rushmorem" <rushmore@webenchanter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] habitat: fix naming collision
Date: Thu, 14 Jul 2016 03:41:48 +0000
Message-ID: <16942.patch.3b27257e9a19@nixpkgs.nixlore.dev>
In-Reply-To: <16942@nixpkgs.nixlore.dev>
References: <16942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16942/commits/3b27257e9a199679f0ffa164454b21822b4959ef
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/habitat/chroot-env.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/habitat/chroot-env.nix b/pkgs/applications/networking/cluster/habitat/chroot-env.nix
index 388477f96e85..7d6b3749904b 100644
--- a/pkgs/applications/networking/cluster/habitat/chroot-env.nix
+++ b/pkgs/applications/networking/cluster/habitat/chroot-env.nix
@@ -3,7 +3,7 @@
 { habitat, libsodium, libarchive, openssl, buildFHSUserEnv }:
 
 buildFHSUserEnv {
-    name = "hab";
+    name = "habitat-sh";
     targetPkgs = pkgs: [ habitat libsodium libarchive openssl ];
     runScript = "bash";
 }

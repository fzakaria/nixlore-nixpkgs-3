From: "Alexander V. Nikolaev" <avn@daemon.hole.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vault: Propagate from goPackages to top-level
Date: Mon, 10 Aug 2015 12:36:29 +0000
Message-ID: <9191.patch.2d0286f8f25e@nixpkgs.nixlore.dev>
In-Reply-To: <9191@nixpkgs.nixlore.dev>
References: <9191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9191/commits/2d0286f8f25e0df8eded78ee1da39bef95b2059d
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b7a41250de8..913949edea24 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15032,6 +15032,8 @@ let
 
   utf8proc = callPackage ../development/libraries/utf8proc { };
 
+  vault = goPackages.vault;
+
   vbam = callPackage ../misc/emulators/vbam {
     inherit (xlibs) libpthreadstubs;
   };

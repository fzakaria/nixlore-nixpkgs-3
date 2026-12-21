From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k3s: export CGO_CFLAGS through env
Date: Mon, 21 Dec 2026 11:03:01 +0000
Message-ID: <605441.patch.95705e56fc42@nixpkgs.nixlore.dev>
In-Reply-To: <605441@nixpkgs.nixlore.dev>
References: <605441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605441/commits/95705e56fc42df6bdaf43d188cd066c65e3dfd46
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/applications/networking/cluster/k3s/builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index cd1a6c8b2644..7ad5cae17f39 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -322,7 +322,7 @@ let
       ];
 
       # Set flags for sqlite dbstat
-      CGO_CFLAGS = "-DSQLITE_ENABLE_DBSTAT_VTAB=1 -DSQLITE_USE_ALLOCA=1";
+      env.CGO_CFLAGS = "-DSQLITE_ENABLE_DBSTAT_VTAB=1 -DSQLITE_USE_ALLOCA=1";
 
       # Copy manifests and static charts pre build so they get embedded during build
       preBuild = ''

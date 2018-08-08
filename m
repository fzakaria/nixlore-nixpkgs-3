From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] radare2-cutter: use newer r2, fix (latest rev used by cutter-git)
Date: Wed, 08 Aug 2018 00:57:06 +0000
Message-ID: <44650.patch.ec7af525bae2@nixpkgs.nixlore.dev>
In-Reply-To: <44650@nixpkgs.nixlore.dev>
References: <44650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44650/commits/ec7af525bae2816cc26785aced3034706f7e81e1
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/analysis/radare2-cutter/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/analysis/radare2-cutter/default.nix b/pkgs/development/tools/analysis/radare2-cutter/default.nix
index ff2b4d3b54f5..b427499ad99f 100644
--- a/pkgs/development/tools/analysis/radare2-cutter/default.nix
+++ b/pkgs/development/tools/analysis/radare2-cutter/default.nix
@@ -13,8 +13,10 @@ let
     src = fetchFromGitHub {
       owner = "radare";
       repo = "radare2";
-      rev = "a98557bfbfa96e9f677a8c779ee78085ee5a23bb";
-      sha256 = "04jl1lq3dqljb6vagzlym4wc867ayhx1v52f75rkfz0iybsh249r";
+      # XXX: The revision used here should match what Cutter uses as submodule.
+      # For now it's the revision cutter-git uses for r2.
+      rev = "c9ec8b54b9ba32ba6712f319825f8d032e573e68";
+      sha256 = "04ri3wis8l1mbcp2gx419x7yfimljn7xa01izch71jy2h2mzk3z6";
     };
   });
   version = "1.6";

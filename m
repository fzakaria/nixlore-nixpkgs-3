From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xfce: use updateScript from pkgs
Date: Wed, 15 Apr 2020 14:40:34 +0000
Message-ID: <85304.patch.2b9850589033@nixpkgs.nixlore.dev>
In-Reply-To: <85304@nixpkgs.nixlore.dev>
References: <85304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85304/commits/2b9850589033fec49b4749bfc4317727a33585ae
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index e90eaa47e828..0eb66b170aa1 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -3,7 +3,7 @@
 lib.makeScope pkgs.newScope (self: with self; {
   #### NixOS support
 
-  updateScript = callPackage ../../common-updater/update-script.nix { };
+  updateScript = pkgs.genericUpdater;
 
   gitLister = url:
     "${pkgs.common-updater-scripts}/bin/list-git-tags ${url}";

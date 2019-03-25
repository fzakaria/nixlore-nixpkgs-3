From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] evince: enable XPS support by default
Date: Mon, 25 Mar 2019 14:48:06 +0000
Message-ID: <58259.patch.e119590f6516@nixpkgs.nixlore.dev>
In-Reply-To: <58259@nixpkgs.nixlore.dev>
References: <58259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58259/commits/e119590f65162543211cbd5cb0875d8485a6a5c1
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/core/evince/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/core/evince/default.nix b/pkgs/desktops/gnome-3/core/evince/default.nix
index f7e566f7ff62..0233d14a16a0 100644
--- a/pkgs/desktops/gnome-3/core/evince/default.nix
+++ b/pkgs/desktops/gnome-3/core/evince/default.nix
@@ -6,7 +6,7 @@
 , libgxps
 , gst_all_1
 , recentListSize ? null # 5 is not enough, allow passing a different number
-, supportXPS ? false    # Open XML Paper Specification via libgxps
+, supportXPS ? true    # Open XML Paper Specification via libgxps
 , supportMultimedia ? true
 , autoreconfHook, pruneLibtoolFiles
 }:

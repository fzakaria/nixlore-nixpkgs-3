From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] utillinuxMinimal: Make sure PAM is not in the closure
Date: Mon, 04 Nov 2019 22:30:55 +0000
Message-ID: <72802.patch.30637953e108@nixpkgs.nixlore.dev>
In-Reply-To: <72802@nixpkgs.nixlore.dev>
References: <72802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72802/commits/30637953e1085d1031e588a2715b082c642dc8ad
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

util-linux minial is meant to be minimal and PAM is not minimal.
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index caa0e13e4f86..c21212736368 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16857,7 +16857,9 @@ in
   utillinuxMinimal = if stdenv.isLinux then appendToName "minimal" (utillinux.override {
     minimal = true;
     ncurses = null;
+    pam = null;
     perl = null;
+    shadow = shadow.override { pam = null; };
     systemd = null;
   }) else utillinux;
 

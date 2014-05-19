From: "Luca Bruno" <lethalman88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 69/73] gnome 3.12: compile clutter-gtk and clutter-gst with clutter 1.18
Date: Mon, 19 May 2014 20:25:01 +0000
Message-ID: <2694.patch.bf280dbbed1a@nixpkgs.nixlore.dev>
In-Reply-To: <2694@nixpkgs.nixlore.dev>
References: <2694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2694/commits/bf280dbbed1a3c5c13d5de95a226df5f4ea712e7
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.12/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/gnome-3/3.12/default.nix b/pkgs/desktops/gnome-3/3.12/default.nix
index ec18dbd0b79e..87fbfd437cce 100644
--- a/pkgs/desktops/gnome-3/3.12/default.nix
+++ b/pkgs/desktops/gnome-3/3.12/default.nix
@@ -4,6 +4,8 @@ rec {
   inherit (pkgs) glib gtk2 gtk3 gnome2;
   gnome3 = pkgs.gnome3_12;
   clutter = pkgs.clutter_1_18;
+  clutter_gtk = pkgs.clutter_gtk.override { inherit clutter; };
+  clutter-gst = pkgs.clutter-gst.override { inherit clutter; };
   upower = pkgs.upower_99;
   cogl = pkgs.cogl_1_18;
   gtk = gtk3; # just to be sure

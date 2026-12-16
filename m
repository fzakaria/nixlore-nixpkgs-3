From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] epiphany: fix several CVEs
Date: Wed, 16 Dec 2026 20:46:49 +0000
Message-ID: <603403.patch.69ce7e0edd66@nixpkgs.nixlore.dev>
In-Reply-To: <603403@nixpkgs.nixlore.dev>
References: <603403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603403/commits/69ce7e0edd66a4e21748d53b159b30188983ecd6
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the following security issues:

CVE-2026-115683
https://github.com/NixOS/nixpkgs/issues/581364
https://gitlab.gnome.org/GNOME/epiphany/-/work_items/2978

CVE-2026-118598
https://github.com/NixOS/nixpkgs/issues/581716
https://gitlab.gnome.org/GNOME/epiphany/-/work_items/2976

CVE-2026-118599
https://github.com/NixOS/nixpkgs/issues/581717
https://gitlab.gnome.org/GNOME/epiphany/-/work_items/2988

CVE-2026-94291
https://gitlab.gnome.org/GNOME/epiphany/-/work_items/2952

Not-cherry-picked-because: On unstable and 26.11, these CVEs are already fixed in epiphany 51.2
---
 pkgs/by-name/ep/epiphany/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/ep/epiphany/package.nix b/pkgs/by-name/ep/epiphany/package.nix
index 53fa22c276ac..becf5f274e5f 100644
--- a/pkgs/by-name/ep/epiphany/package.nix
+++ b/pkgs/by-name/ep/epiphany/package.nix
@@ -5,6 +5,7 @@
   meson,
   ninja,
   gettext,
+  fetchpatch,
   fetchurl,
   pkg-config,
   gtk4,
@@ -50,6 +51,27 @@ stdenv.mkDerivation (finalAttrs: {
     # Upstream issue: https://gitlab.gnome.org/GNOME/epiphany/-/work_items/2897
     # Upstream PR: https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2123
     ./CVE-2026-18487.patch
+
+    (fetchpatch {
+      name = "CVE-2026-115683.patch";
+      url = "https://gitlab.gnome.org/GNOME/epiphany/-/commit/6007c3981e3217b86d4e1936d813e5c17f0a0f3d.patch";
+      hash = "sha256-RX4EaBBKc1I9K2NqCQm+oiamyUcohd7lI5IrsJ/H/u4=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-118598.patch";
+      url = "https://gitlab.gnome.org/GNOME/epiphany/-/commit/d2dc4a73a3725589daaebde238474f1b476a8306.patch";
+      hash = "sha256-kT9dZUM7FDgXsJF0Wz1pAiIDzrCUMHQHntFAYoeRLMg=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-118599.patch";
+      url = "https://gitlab.gnome.org/GNOME/epiphany/-/commit/22433332f7e4a5e085d506f472705493b76750ce.patch";
+      hash = "sha256-pz/mAzLNEaz2J8EeAPb62m2oirJ742DbzbglwK6aSCY=";
+    })
+    (fetchpatch {
+      name = "CVE-2026-94291.patch";
+      url = "https://gitlab.gnome.org/GNOME/epiphany/-/commit/2b577758dad60fce3c1d2680405fc9343d0463ca.patch";
+      hash = "sha256-/y+uqCylBgBFLzvE5rk4r1Jc0MIUVJ+jynxGvH9i/sM=";
+    })
   ];
 
   nativeBuildInputs = [

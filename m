From: "jmir1" <joel@miramon.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.copyous: fix dependencies
Date: Wed, 30 Dec 2026 00:02:41 +0000
Message-ID: <609205.patch.8fb57d673149@nixpkgs.nixlore.dev>
In-Reply-To: <609205@nixpkgs.nixlore.dev>
References: <609205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609205/commits/8fb57d673149b68125d42fb600fbf7536ec44a1f
X-GitHub-Login: jmir1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #588377, also see #490431
---
 pkgs/desktops/gnome/extensions/extensionOverrides.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index 11fe385e620f..decfeff7d80d 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -13,6 +13,7 @@
   gobject-introspection,
   gsound,
   hddtemp,
+  libgda5,
   libgtop,
   libhandy,
   liquidctl,
@@ -89,6 +90,8 @@ lib.trivial.pipe super [
       gsound
     ];
     preInstall = ''
+      sed -i "1i import GIRepository from 'gi://GIRepository';\nGIRepository.Repository.dup_default().prepend_search_path('${libgda5}/lib/girepository-1.0');\nGIRepository.Repository.dup_default().prepend_search_path('${gsound}/lib/girepository-1.0');\n" lib/preferences/dependencies/dependencies.js
+      sed -i "1i import GIRepository from 'gi://GIRepository';\nGIRepository.Repository.dup_default().prepend_search_path('${libgda5}/lib/girepository-1.0');\n" lib/database/entryTracker.js
       sed -i "1i import GIRepository from 'gi://GIRepository';\nGIRepository.Repository.dup_default().prepend_search_path('${gsound}/lib/girepository-1.0');\n" lib/common/sound.js
       sed -i "1i import GIRepository from 'gi://GIRepository';\nGIRepository.Repository.dup_default().prepend_search_path('${gsound}/lib/girepository-1.0');\n" lib/preferences/general/feedbackSettings.js
     '';

From: "Jan Fooken" <dev@janvhs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] gnome-initial-setup: fix gnome-session-ctl path
Date: Fri, 30 Oct 2026 19:09:18 +0000
Message-ID: <581083.patch.a2fa0e636bf0@nixpkgs.nixlore.dev>
In-Reply-To: <581083@nixpkgs.nixlore.dev>
References: <581083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581083/commits/a2fa0e636bf0482e9cd06710dd224a18373cd1e2
X-GitHub-Login: janvhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, gnome-session-ctl was referenced using gnome-initial-setup's
own libexec directory.  Due to this mistake, gnome-initial-setup.service
was unable to find gnome-session-ctl, resulting in an error "No such file
or directory".  This patch changes the gnome-session-ctl path to point to
the correct location in the nix store.
---
 pkgs/by-name/gn/gnome-initial-setup/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-initial-setup/package.nix b/pkgs/by-name/gn/gnome-initial-setup/package.nix
index 9b23f091b80e..5f4e58cd903b 100644
--- a/pkgs/by-name/gn/gnome-initial-setup/package.nix
+++ b/pkgs/by-name/gn/gnome-initial-setup/package.nix
@@ -33,6 +33,7 @@
   tzdata,
   gnome-tecla,
   gsettings-desktop-schemas,
+  gnome-session-ctl,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -90,6 +91,11 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dparental_controls=disabled"
   ];
 
+  postPatch = ''
+    substituteInPlace data/gnome-initial-setup.service.in \
+      --replace-fail '@libexecdir@/gnome-session-ctl' '${gnome-session-ctl}/libexec/gnome-session-ctl'
+  '';
+
   passthru = {
     updateScript = gnome.updateScript { packageName = "gnome-initial-setup"; };
   };

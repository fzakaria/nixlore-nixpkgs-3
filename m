From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] autokey: use GitHub releases for update script
Date: Fri, 18 Dec 2026 17:13:24 +0000
Message-ID: <604311.patch.e75d9baa25f3@nixpkgs.nixlore.dev>
In-Reply-To: <604311@nixpkgs.nixlore.dev>
References: <604311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604311/commits/e75d9baa25f3972741f0b005448539f9008f14fc
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/au/autokey/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/au/autokey/package.nix b/pkgs/by-name/au/autokey/package.nix
index fc69b06426c2..de153edaf131 100644
--- a/pkgs/by-name/au/autokey/package.nix
+++ b/pkgs/by-name/au/autokey/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  nix-update-script,
   wrapGAppsHook3,
   gobject-introspection,
   imagemagick,
@@ -90,6 +91,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     rm $out/bin/autokey-qt $out/share/applications/autokey-qt.desktop
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+
   meta = {
     description = "Desktop automation utility for Linux and X11";
     homepage = "https://github.com/autokey/autokey";

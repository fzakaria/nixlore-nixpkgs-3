From: "alsaghir" <ahmedalsaghirxyz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] github-copilot-app: rename desktop file to match app_id
Date: Sat, 19 Dec 2026 21:27:44 +0000
Message-ID: <604806.patch.2c81433ce990@nixpkgs.nixlore.dev>
In-Reply-To: <604806@nixpkgs.nixlore.dev>
References: <604806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604806/commits/2c81433ce990b4e5668bba28da987c1dbf8c271d
X-GitHub-Login: alsaghir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream .deb installs 'GitHub Copilot.desktop', while the renamed executable and StartupWMClass are github-copilot-app. Wayland compositors (e.g. KWin 6) look up <app_id>.desktop directly and fall back to a generic icon when the filename does not match. Renaming the desktop file to github-copilot-app.desktop fixes Wayland window and Alt+Tab icons.
---
 pkgs/by-name/gi/github-copilot-app/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/github-copilot-app/package.nix b/pkgs/by-name/gi/github-copilot-app/package.nix
index 03bd686e580a..ffc0a83cbac8 100644
--- a/pkgs/by-name/gi/github-copilot-app/package.nix
+++ b/pkgs/by-name/gi/github-copilot-app/package.nix
@@ -120,8 +120,11 @@ stdenv.mkDerivation {
         mv usr/bin/github $out/bin/github-copilot-app
         cp usr/bin/git-credential-copilot $out/bin/
 
+        # Rename desktop file to match the executable/app_id for Wayland icon lookup
+        mv "$out/share/applications/GitHub Copilot.desktop" "$out/share/applications/github-copilot-app.desktop"
+
         # Update desktop file to use the new executable name
-        substituteInPlace $out/share/applications/*.desktop \
+        substituteInPlace "$out/share/applications/github-copilot-app.desktop" \
           --replace-fail "Exec=github" "Exec=github-copilot-app" \
           --replace-fail "StartupWMClass=github" "StartupWMClass=github-copilot-app"
       ''

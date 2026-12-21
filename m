From: "aciddemon" <15729021+AcidDemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.tmux-sessionx: 0-unstable-2024-09-22 -> 0-unstable-2026-10-21
Date: Mon, 21 Dec 2026 18:54:08 +0000
Message-ID: <605650.patch.76a930677fe8@nixpkgs.nixlore.dev>
In-Reply-To: <605650@nixpkgs.nixlore.dev>
References: <605650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605650/commits/76a930677fe8880137cac48c018f60b6b24dd4a2
X-GitHub-Login: AcidDemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 715f7bd5f6a2..645f45b1524d 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -1104,21 +1104,17 @@ in
 
   tmux-sessionx = mkTmuxPlugin {
     pluginName = "sessionx";
-    version = "0-unstable-2024-09-22";
+    version = "0-unstable-2026-10-21";
     src = fetchFromGitHub {
       owner = "omerxx";
       repo = "tmux-sessionx";
-      rev = "508359b8a6e2e242a9270292160624406be3bbca";
-      hash = "sha256-nbzn3qxMGRzxFnLBVrjqGl09++9YOK4QrLoYiHUS9jY=";
+      rev = "8df6df56639acedb5343a6db02cf58120ff09ef7";
+      hash = "sha256-5uQsI6I5ITadT5wBVtdWTV5PNBYtqPS4Xf3EVTSzRiY=";
     };
     nativeBuildInputs = [ pkgs.makeWrapper ];
     postPatch = ''
       substituteInPlace sessionx.tmux \
         --replace-fail "\$CURRENT_DIR/scripts/sessionx.sh" "$out/share/tmux-plugins/sessionx/scripts/sessionx.sh"
-      substituteInPlace scripts/sessionx.sh \
-        --replace-fail "/tmux-sessionx/scripts/preview.sh" "$out/share/tmux-plugins/sessionx/scripts/preview.sh"
-      substituteInPlace scripts/sessionx.sh \
-        --replace-fail "/tmux-sessionx/scripts/reload_sessions.sh" "$out/share/tmux-plugins/sessionx/scripts/reload_sessions.sh"
     '';
     postInstall = ''
       chmod +x $target/scripts/sessionx.sh

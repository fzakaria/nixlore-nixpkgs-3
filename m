From: "fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpd-notification: correct updateScript
Date: Fri, 18 Dec 2026 21:25:48 +0000
Message-ID: <604415.patch.a7549cb61c57@nixpkgs.nixlore.dev>
In-Reply-To: <604415@nixpkgs.nixlore.dev>
References: <604415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604415/commits/a7549cb61c57026fecf5cbfb8798b7ee089e04d2
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd-notification/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpd-notification/package.nix b/pkgs/by-name/mp/mpd-notification/package.nix
index 8f172398b6fc..345fee823947 100644
--- a/pkgs/by-name/mp/mpd-notification/package.nix
+++ b/pkgs/by-name/mp/mpd-notification/package.nix
@@ -54,7 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace systemd/mpd-notification.service --replace-fail /usr $out
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    # upstream has non-release tags like ffmpeg-7, iniparser-4-2-2, mpd-0-20
+    extraArgs = [ "--version-regex=^([0-9.]+)$" ];
+  };
 
   meta = {
     description = "Notifications for mpd";

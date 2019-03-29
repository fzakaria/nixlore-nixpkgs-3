From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] westonLite: Fix the build
Date: Fri, 29 Mar 2019 07:33:34 +0000
Message-ID: <58522.patch.699f873adea2@nixpkgs.nixlore.dev>
In-Reply-To: <58522@nixpkgs.nixlore.dev>
References: <58522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58522/commits/699f873adea27e5afbe71ddb4c5d36211eb9e93d
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/weston/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
index c34a989ce209..826d210d85b5 100644
--- a/pkgs/applications/window-managers/weston/default.nix
+++ b/pkgs/applications/window-managers/weston/default.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
   mesonFlags= [
     "-Dbackend-rdp=${boolToString (freerdp != null)}"
     "-Dremoting=false" # TODO
+    "-Dimage-webp=${boolToString (libwebp != null)}"
     "-Dsimple-dmabuf-drm=" # Disables all drivers
     "-Dtest-junit-xml=false"
     "-Dbackend-drm-screencast-vaapi=${boolToString (vaapi != null)}"

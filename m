From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] Make it clear that all simple-dmabuf-drm drivers are disabled
Date: Fri, 29 Mar 2019 07:33:30 +0000
Message-ID: <58522.patch.ca7495ef80ac@nixpkgs.nixlore.dev>
In-Reply-To: <58522@nixpkgs.nixlore.dev>
References: <58522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58522/commits/ca7495ef80ac4a5ba50c858aa7d7fe807ba1350d
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We build with -Dauto_features=disabled
---
 pkgs/applications/window-managers/weston/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
index 0525b7e48fab..3f4a0727d110 100644
--- a/pkgs/applications/window-managers/weston/default.nix
+++ b/pkgs/applications/window-managers/weston/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   mesonFlags= [
     "-Dbackend-rdp=${boolToString (freerdp != null)}"
     "-Dremoting=false" # TODO
-    "-Dsimple-dmabuf-drm=auto"
+    "-Dsimple-dmabuf-drm=" # Disables all drivers
     "-Dtest-junit-xml=false"
     #"--enable-clients"
     #"--disable-setuid-install" # prevent install target to chown root weston-launch, which fails

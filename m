From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] weston: Disable the simple and demo clients
Date: Fri, 29 Mar 2019 07:33:32 +0000
Message-ID: <58522.patch.1cf8e0d2028a@nixpkgs.nixlore.dev>
In-Reply-To: <58522@nixpkgs.nixlore.dev>
References: <58522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58522/commits/1cf8e0d2028a0cd39cf37d6e595324f7f989eb06
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/weston/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
index 3f4a0727d110..81a8aa04d979 100644
--- a/pkgs/applications/window-managers/weston/default.nix
+++ b/pkgs/applications/window-managers/weston/default.nix
@@ -29,10 +29,13 @@ stdenv.mkDerivation rec {
     "-Dremoting=false" # TODO
     "-Dsimple-dmabuf-drm=" # Disables all drivers
     "-Dtest-junit-xml=false"
-    #"--enable-clients"
-    #"--disable-setuid-install" # prevent install target to chown root weston-launch, which fails
     "-Dbackend-drm-screencast-vaapi=${boolToString (vaapi != null)}"
     "-Dxwayland=${boolToString (xwayland != null)}" # Default is true!
+    "-Ddemo-clients=false"
+    "-Dsimple-clients="
+    # TODO:
+    #"--enable-clients"
+    #"--disable-setuid-install" # prevent install target to chown root weston-launch, which fails
   ] ++ optionals (xwayland != null) [
     "-Dxwayland-path=${xwayland.out}/bin/Xwayland"
   ];

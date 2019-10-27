From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] docker: fix build
Date: Sun, 27 Oct 2019 10:50:06 +0000
Message-ID: <72074.patch.b4e85bd1c03d@nixpkgs.nixlore.dev>
In-Reply-To: <72074@nixpkgs.nixlore.dev>
References: <72074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72074/commits/b4e85bd1c03d700ee1a0ab27ca58c5b9f9b27d50
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index ccea4452cab9..070e176021aa 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -60,11 +60,11 @@ rec {
 
     inherit docker-runc docker-containerd docker-proxy docker-tini;
 
-    DOCKER_BUILDTAGS = []
-      ++ optional (systemd != null) [ "journald" ]
+    env.DOCKER_BUILDTAGS = toString ([]
+      ++ optional (systemd != null) "journald"
       ++ optional (btrfs-progs == null) "exclude_graphdriver_btrfs"
       ++ optional (lvm2 == null) "exclude_graphdriver_devicemapper"
-      ++ optional (libseccomp != null) "seccomp";
+      ++ optional (libseccomp != null) "seccomp");
 
    }) // {
     inherit version rev;

From: "Periklis Tsirakidis" <periklis.tsirakidis@holidaycheck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fixup! docker-cli: enable darwin support
Date: Thu, 16 Nov 2017 11:53:25 +0000
Message-ID: <31737.patch.4a2bd8ed145f@nixpkgs.nixlore.dev>
In-Reply-To: <31737@nixpkgs.nixlore.dev>
References: <31737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31737/commits/4a2bd8ed145f5f18cbdfa64bab5ccd2e655c879c
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 467b966f3ab0..ae3106669b52 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -63,7 +63,7 @@ rec {
   in
     stdenv.mkDerivation ((optionalAttrs (stdenv.isLinux) rec {
 
-    inherit docker-runc docker-containerd docker-tini;
+    inherit docker-runc docker-containerd docker-proxy docker-tini;
 
     DOCKER_BUILDTAGS = []
       ++ optional (systemd != null) [ "journald" ]

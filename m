From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-docker-py: fix dependency: requests -> requests2
Date: Mon, 19 Oct 2015 20:04:15 +0000
Message-ID: <10485.patch.98152180cfeb@nixpkgs.nixlore.dev>
In-Reply-To: <10485@nixpkgs.nixlore.dev>
References: <10485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10485/commits/98152180cfeb77d976bc4122c402286f31c9082a
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c42b1e57f988..d2dec410bf00 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3122,7 +3122,7 @@ let
       md5 = "07a5f41fd3f8cc72d05deed628700e99";
     };
 
-    propagatedBuildInputs = with self; [ six requests websocket_client ];
+    propagatedBuildInputs = with self; [ six requests2 websocket_client ];
 
     # Version conflict
     doCheck = false;
@@ -7226,7 +7226,7 @@ let
     disabled = isPy3k;
 
     propagatedBuildInputs = with self; [
-      requests2 # Needs to be first, no idea why...
+      requests2
       cgroup-utils docker-custom docutils lti mock pygments
       pymongo pyyaml rpyc sh simpleldap sphinx_rtd_theme tidylib
       websocket_client watchdog webpy-custom

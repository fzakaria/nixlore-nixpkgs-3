From: "Alec Snyder" <linuxbash8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] git-town: init at 7.2.0 reorder handles and clean up imports
Date: Sun, 27 Jan 2019 21:37:19 +0000
Message-ID: <54732.patch.f80a30b6d047@nixpkgs.nixlore.dev>
In-Reply-To: <54732@nixpkgs.nixlore.dev>
References: <54732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54732/commits/f80a30b6d047c3deb077fd448b076ab15735dc6c
X-GitHub-Login: allonsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      | 2 +-
 pkgs/tools/misc/git-town/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3e8b659093b9..3dc76d664d6c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -238,8 +238,8 @@
   };
   allonsy = {
     email = "linuxbash8@gmail.com";
-    name = "Alec Snyder";
     github = "allonsy";
+    name = "Alec Snyder";
   };
   alunduil = {
     email = "alunduil@gmail.com";
diff --git a/pkgs/tools/misc/git-town/default.nix b/pkgs/tools/misc/git-town/default.nix
index 919b1e0f5304..afcf9cf4c781 100644
--- a/pkgs/tools/misc/git-town/default.nix
+++ b/pkgs/tools/misc/git-town/default.nix
@@ -18,7 +18,7 @@
     meta = with stdenv.lib; {
       description = "Generic, high-level git support for git-flow workflows";
       homepage = http://www.git-town.com/;
-      maintainers = with maintainers; [ allonsy ];
+      maintainers = [ maintainers.allonsy ];
       license = licenses.mit;
     };
   }

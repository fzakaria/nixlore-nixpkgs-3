From: "Nicolas B. Pierron" <nicolas.b.pierron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/44] Replace with statements of stdenvDefault to rely on pkgs instead of self.
Date: Thu, 17 Mar 2016 21:35:46 +0000
Message-ID: <14000.patch.be3531a56e15@nixpkgs.nixlore.dev>
In-Reply-To: <14000@nixpkgs.nixlore.dev>
References: <14000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14000/commits/be3531a56e153a4947b4c4b5f22a43e65b174d5e
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d5bf04cfa3e..9cb6b371427c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -130,7 +130,7 @@ let
       stdenvAdapters =
         import ../stdenv/adapters.nix pkgs;
 
-      stdenvDefault = with helperFunctions; with self; with overrides; {
+      stdenvDefault = with pkgs; with stdenvDefault; {
 
 
   ### STANDARD ENVIRONMENT

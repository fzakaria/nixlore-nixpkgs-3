From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orchard: 0.56.1 -> 0.59.0
Date: Thu, 19 Nov 2026 08:07:26 +0000
Message-ID: <590272.patch.7317c61f182d@nixpkgs.nixlore.dev>
In-Reply-To: <590272@nixpkgs.nixlore.dev>
References: <590272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590272/commits/7317c61f182d3c02224ee6a14fa028f97ddf704d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orchard/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/or/orchard/package.nix b/pkgs/by-name/or/orchard/package.nix
index f48de66fba1d..6f411e6e6372 100644
--- a/pkgs/by-name/or/orchard/package.nix
+++ b/pkgs/by-name/or/orchard/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "orchard";
-  version = "0.56.1";
+  version = "0.59.0";
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "orchard";
     rev = version;
-    hash = "sha256-axzEWud7hY321RkbaFtVKhSn7WFHeYOFHDdKRh25zaY=";
+    hash = "sha256-y1p8daH29fwmhdXx/mqsJN7ba3IEMYr2iBlvkAfKOg0=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -25,7 +25,7 @@ buildGoModule rec {
     '';
   };
 
-  vendorHash = "sha256-yFqYNfBHvUiBQ6OZlNq4aUBg48g8VnuIBYEAKKrb6Y4=";
+  vendorHash = "sha256-+ZbD5sUIT086DnwbIjuMDOD/C7gYT4kljuvfMuDIwAU=";
 
   nativeBuildInputs = [ installShellFiles ];
 

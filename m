From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dropbox: add version to package name
Date: Sun, 27 Oct 2019 13:14:06 +0000
Message-ID: <72087.patch.95c943fd4450@nixpkgs.nixlore.dev>
In-Reply-To: <72087@nixpkgs.nixlore.dev>
References: <72087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72087/commits/95c943fd44504d720a064c2ebd12ffa076c7eef5
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, it is very hard to figure out what version of dropbox we're actualy running.
---
 pkgs/applications/networking/dropbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 01707f12da22..bfcf702424c6 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -30,7 +30,7 @@ let
 in
 
 buildFHSUserEnv {
-  name = "dropbox";
+  name = "dropbox-${version}";
 
   targetPkgs = pkgs: with pkgs; with xorg; [
     libICE libSM libX11 libXcomposite libXdamage libXext libXfixes libXrender

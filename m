From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailscale: 0.97-219 -> 0.98-84
Date: Mon, 11 May 2020 09:33:46 +0000
Message-ID: <87591.patch.365655ba954c@nixpkgs.nixlore.dev>
In-Reply-To: <87591@nixpkgs.nixlore.dev>
References: <87591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87591/commits/365655ba954cbd1f33b96f923464d1348894e72b
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tailscale/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
index 24a8aa66151a..d97efd5fb761 100644
--- a/pkgs/servers/tailscale/default.nix
+++ b/pkgs/servers/tailscale/default.nix
@@ -2,15 +2,15 @@
 
 buildGoModule rec {
   pname = "tailscale";
-  version = "0.97-219";
+  version = "0.98-84";
 
   src = fetchFromGitHub {
     owner = "tailscale";
     repo = "tailscale";
     # Tailscale uses "git describe" as version numbers. v0.97-219
     # means "tag v0.97 plus 219 commits", which is what this rev is.
-    rev = "afbfe4f217a2a202f0eefe943c7c1ef648311339";
-    sha256 = "1an897ys3gycdmclqd0yqs9f7q88zxqxyc6r0gcgs4678svxhb68";
+    rev = "8b0be7475b9e10170f46adef1ebd34c9af3f785b";
+    sha256 = "13zr1qd31igxwkxwmgyjnnnj17x0lbbsiklj0n6zlb5kksq4a5vc";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -18,7 +18,7 @@ buildGoModule rec {
   CGO_ENABLED = 0;
 
   goPackagePath = "tailscale.com";
-  modSha256 = "1xgdhbck3pkix10lfshzdszrv6d3p0hbx8jdjvswz7jjd0vzm4x1";
+  modSha256 = "18rzi3qwyxly58zp1h4ps1w4lp0nj991z27fvqk41r2pz3344bzc";
   subPackages = [ "cmd/tailscale" "cmd/tailscaled" ];
 
   postInstall = ''

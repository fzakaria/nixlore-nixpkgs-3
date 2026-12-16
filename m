From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflared: enable structuredAttrs
Date: Wed, 16 Dec 2026 19:14:29 +0000
Message-ID: <603355.patch.e9d0e77f6cea@nixpkgs.nixlore.dev>
In-Reply-To: <603355@nixpkgs.nixlore.dev>
References: <603355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603355/commits/e9d0e77f6cead3fb60c918312b46909559ab5681
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudflared/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cl/cloudflared/package.nix b/pkgs/by-name/cl/cloudflared/package.nix
index 42fba47b03ab..34c04aca6f27 100644
--- a/pkgs/by-name/cl/cloudflared/package.nix
+++ b/pkgs/by-name/cl/cloudflared/package.nix
@@ -78,6 +78,8 @@ buildGoModule (finalAttrs: {
     updateScript = gitUpdater { };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Client for various Cloudflare services, including Tunnel, Access, and DNS over HTTPS";
     longDescription = ''

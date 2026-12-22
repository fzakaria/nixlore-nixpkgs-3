From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sing-geosite: enable structuredAttrs
Date: Tue, 22 Dec 2026 22:07:14 +0000
Message-ID: <606170.patch.da4eee68dd44@nixpkgs.nixlore.dev>
In-Reply-To: <606170@nixpkgs.nixlore.dev>
References: <606170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606170/commits/da4eee68dd443bbd6434d7e1f97c4f05972c00af
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sing-geosite/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/si/sing-geosite/package.nix b/pkgs/by-name/si/sing-geosite/package.nix
index 19d1f779a42f..dc5715f923a6 100644
--- a/pkgs/by-name/si/sing-geosite/package.nix
+++ b/pkgs/by-name/si/sing-geosite/package.nix
@@ -45,6 +45,8 @@ buildGoModule (finalAttrs: {
     runHook postInstall
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Community managed domain list";
     homepage = "https://github.com/SagerNet/sing-geosite";

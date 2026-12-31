From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemdUkify: fix build
Date: Thu, 31 Dec 2026 14:22:10 +0000
Message-ID: <609843.patch.7dfc5720d655@nixpkgs.nixlore.dev>
In-Reply-To: <609843@nixpkgs.nixlore.dev>
References: <609843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609843/commits/7dfc5720d6558e7d3ce6d547b5a194e721b94014
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd 263 runs commands at build time to generate shell completions,
so the pefile dependency is needed at build time even when doCheck is
false.
---
 pkgs/os-specific/linux/systemd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 9a3f01572e32..3265eb8d5038 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -329,7 +329,7 @@ stdenv.mkDerivation (finalAttrs: {
       ]
       ++ lib.optional withMan ps.lxml
       ++ lib.optional withEfi ps.pyelftools
-      ++ lib.optional (withUkify && finalAttrs.finalPackage.doCheck) ps.pefile
+      ++ lib.optional withUkify ps.pefile
     ))
   ]
   ++ lib.optionals withMan [

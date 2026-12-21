From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] vhs: enable structuredAttrs
Date: Mon, 21 Dec 2026 23:12:15 +0000
Message-ID: <605757.patch.b5d32525e1ed@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/b5d32525e1edd182f0aaa5a4573c84ebb5c2dffa
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vh/vhs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vh/vhs/package.nix b/pkgs/by-name/vh/vhs/package.nix
index e8e29ed909df..40c13f7e57c7 100644
--- a/pkgs/by-name/vh/vhs/package.nix
+++ b/pkgs/by-name/vh/vhs/package.nix
@@ -48,6 +48,8 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/vhs completion zsh)
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Tool for generating terminal GIFs with code";
     mainProgram = "vhs";

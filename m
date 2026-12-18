From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vhs: enable structuredAttrs
Date: Fri, 18 Dec 2026 14:36:16 +0000
Message-ID: <604237.patch.b5d32525e1ed@nixpkgs.nixlore.dev>
In-Reply-To: <604237@nixpkgs.nixlore.dev>
References: <604237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604237/commits/b5d32525e1edd182f0aaa5a4573c84ebb5c2dffa
X-GitHub-Login: rntpts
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

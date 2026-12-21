From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] vhs: enable structuredAttrs
Date: Mon, 21 Dec 2026 21:34:14 +0000
Message-ID: <605724.patch.b5d32525e1ed@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/b5d32525e1edd182f0aaa5a4573c84ebb5c2dffa
X-GitHub-Login: lorenzleutgeb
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

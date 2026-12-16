From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastly: enable structuredAttrs
Date: Wed, 16 Dec 2026 19:19:11 +0000
Message-ID: <603366.patch.d6d87752a608@nixpkgs.nixlore.dev>
In-Reply-To: <603366@nixpkgs.nixlore.dev>
References: <603366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603366/commits/d6d87752a608e4948b0f7fe5f5f61753493914c3
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastly/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fa/fastly/package.nix b/pkgs/by-name/fa/fastly/package.nix
index 35f2b1fb6fdf..633a5e7c583f 100644
--- a/pkgs/by-name/fa/fastly/package.nix
+++ b/pkgs/by-name/fa/fastly/package.nix
@@ -59,6 +59,8 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/fastly --completion-script-zsh)
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Command line tool for interacting with the Fastly API";
     homepage = "https://github.com/fastly/cli";

From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghorg: enable structuredAttrs
Date: Wed, 16 Dec 2026 19:15:19 +0000
Message-ID: <603362.patch.fb1965a691e6@nixpkgs.nixlore.dev>
In-Reply-To: <603362@nixpkgs.nixlore.dev>
References: <603362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603362/commits/fb1965a691e6c52a42833310b20f8d2692021c76
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghorg/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gh/ghorg/package.nix b/pkgs/by-name/gh/ghorg/package.nix
index 6fa76428045d..0e112b604310 100644
--- a/pkgs/by-name/gh/ghorg/package.nix
+++ b/pkgs/by-name/gh/ghorg/package.nix
@@ -36,6 +36,8 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/ghorg completion zsh)
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Quickly clone an entire org/users repositories into one directory";
     longDescription = ''

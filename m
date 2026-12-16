From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotool: enable structuredAttrs
Date: Wed, 16 Dec 2026 19:22:11 +0000
Message-ID: <603370.patch.ed83e825e7aa@nixpkgs.nixlore.dev>
In-Reply-To: <603370@nixpkgs.nixlore.dev>
References: <603370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603370/commits/ed83e825e7aa1a954a9bbf8b9122613e84578747
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dotool/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/do/dotool/package.nix b/pkgs/by-name/do/dotool/package.nix
index 837c0dc44c40..1ddc7692889f 100644
--- a/pkgs/by-name/do/dotool/package.nix
+++ b/pkgs/by-name/do/dotool/package.nix
@@ -49,6 +49,8 @@ buildGoModule (finalAttrs: {
     installManPage doc/dotool.1
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Command to simulate input anywhere";
     homepage = "https://git.sr.ht/~geb/dotool";

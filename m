From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomuks-web: enable structuredAttrs
Date: Mon, 21 Dec 2026 00:20:57 +0000
Message-ID: <605271.patch.4ab109247177@nixpkgs.nixlore.dev>
In-Reply-To: <605271@nixpkgs.nixlore.dev>
References: <605271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605271/commits/4ab109247177a42cbae80f2b287ea72a39dff8e6
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomuks-web/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
index b10972f69919..b51d703b115c 100644
--- a/pkgs/by-name/go/gomuks-web/package.nix
+++ b/pkgs/by-name/go/gomuks-web/package.nix
@@ -78,6 +78,8 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = ./update.sh;
 
+  __structuredAttrs = true;
+
   meta = {
     mainProgram = "gomuks-web";
     description = "Matrix client written in Go";

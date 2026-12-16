From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/80] go-crx3: enable structuredAttrs
Date: Wed, 16 Dec 2026 21:30:33 +0000
Message-ID: <603416.patch.10b785b2c584@nixpkgs.nixlore.dev>
In-Reply-To: <603416@nixpkgs.nixlore.dev>
References: <603416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603416/commits/10b785b2c58418cfbd95eb1a9b66ee240b5aa5a3
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-crx3/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/go-crx3/package.nix b/pkgs/by-name/go/go-crx3/package.nix
index 0a950696f73f..74d0ac7f7667 100644
--- a/pkgs/by-name/go/go-crx3/package.nix
+++ b/pkgs/by-name/go/go-crx3/package.nix
@@ -47,6 +47,8 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Chrome browser extension tools";
     homepage = "https://github.com/mmadfox/go-crx3";

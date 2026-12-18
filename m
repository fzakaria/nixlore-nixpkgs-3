From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] statik: enable structuredAttrs
Date: Fri, 18 Dec 2026 14:34:59 +0000
Message-ID: <604235.patch.90f0ec0a02f6@nixpkgs.nixlore.dev>
In-Reply-To: <604235@nixpkgs.nixlore.dev>
References: <604235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604235/commits/90f0ec0a02f6c39045e07ab6863575b95a39958d
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/statik/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/st/statik/package.nix b/pkgs/by-name/st/statik/package.nix
index 8ee669d4bc6e..543b4f7c0bd5 100644
--- a/pkgs/by-name/st/statik/package.nix
+++ b/pkgs/by-name/st/statik/package.nix
@@ -27,6 +27,8 @@ buildGoModule (finalAttrs: {
   # which is not the case once entered the nix store
   doCheck = false;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/rakyll/statik";
     description = "Embed files into a Go executable";

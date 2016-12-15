From: "John Ericson" <jericson@galois.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] linux stdenv: Fix assert that broke tests...and hydra
Date: Thu, 15 Dec 2016 22:13:17 +0000
Message-ID: <21189.patch.a94af71da71e@nixpkgs.nixlore.dev>
In-Reply-To: <21189@nixpkgs.nixlore.dev>
References: <21189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21189/commits/a94af71da71ebc4a52c002891d813cf2689fc950
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/linux/make-bootstrap-tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 7063d7bfcb6a..26dfee252303 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -180,7 +180,7 @@ rec {
     allPackages = assert false; null;
 
     platform = assert false; null;
-    crossSystem = assert false; null;
+    crossSystem = null;
     config = assert false; null;
   }).bootstrapTools;
 

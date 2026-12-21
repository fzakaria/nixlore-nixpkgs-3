From: "Terje Larsen" <terlar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] d2: 0.11.0 -> 0.12.0
Date: Mon, 21 Dec 2026 09:28:50 +0000
Message-ID: <605400.patch.f27df61e12c2@nixpkgs.nixlore.dev>
In-Reply-To: <605400@nixpkgs.nixlore.dev>
References: <605400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605400/commits/f27df61e12c27be71a4b0b65b6cc47aff98b935a
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/d2/d2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
index ea39dd503fe4..bbc9648f2849 100644
--- a/pkgs/by-name/d2/d2/package.nix
+++ b/pkgs/by-name/d2/d2/package.nix
@@ -11,20 +11,20 @@
 
 buildGo127Module (finalAttrs: {
   pname = "d2";
-  version = "0.11.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "d2lang";
     repo = "d2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sqGrKbANXFSGcfQPLF420gBF9Q4AHmWFAuaTXCfYokY=";
+    hash = "sha256-Ct+8Qnwj9jgkpDDGYW+h/6G12vCaZdHWBfyCcSLebIo=";
   };
 
   # d2renderers/d2raster's TestRasterPackageHasNoIOCapabilities shells out to
   # `go list -mod=readonly -deps`, which bypasses the vendor directory and needs
   # a populated module cache.
   proxyVendor = true;
-  vendorHash = "sha256-eX1yjG2AyaCPJkXTtIQtWQGykgutPCU17MMzqkpaf50=";
+  vendorHash = "sha256-H+VQhlGwjC/ZhL/dHxsegGTs1XEamLozEyO05ingmvg=";
 
   # Allow localhost binding in tests on Darwin sandbox (TestMCPImageAccess uses httptest).
   __darwinAllowLocalNetworking = true;

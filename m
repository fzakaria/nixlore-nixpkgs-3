From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/86] d2: 0.12.0 -> 0.12.1
Date: Sat, 08 Aug 2026 19:58:27 +0000
Message-ID: <550583.patch.0cc3104cea50@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/0cc3104cea50259a7242270d85ce8a0f3a94e8c4
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/d2/d2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
index 3e2f5de945bc..785ebf893d27 100644
--- a/pkgs/by-name/d2/d2/package.nix
+++ b/pkgs/by-name/d2/d2/package.nix
@@ -12,13 +12,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "d2";
-  version = "0.12.0";
+  version = "0.12.1";
 
   src = fetchFromGitHub {
     owner = "d2lang";
     repo = "d2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ct+8Qnwj9jgkpDDGYW+h/6G12vCaZdHWBfyCcSLebIo=";
+    hash = "sha256-U8d+wzybt0vFP8N8EEYM6pS4WbNQmlmWFsbuG7QfuRo=";
   };
 
   postPatch = ''
@@ -30,7 +30,7 @@ buildGo127Module (finalAttrs: {
   # `go list -mod=readonly -deps`, which bypasses the vendor directory and needs
   # a populated module cache.
   proxyVendor = true;
-  vendorHash = "sha256-H+VQhlGwjC/ZhL/dHxsegGTs1XEamLozEyO05ingmvg=";
+  vendorHash = "sha256-66BW57Snk8o73seU/UVITuWQBgNW+YLDe9zhwWfP08Y=";
 
   # Allow localhost binding in tests on Darwin sandbox (TestMCPImageAccess uses httptest).
   __darwinAllowLocalNetworking = true;

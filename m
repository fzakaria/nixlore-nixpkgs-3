From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] revive: 1.17.1 -> 1.18.0
Date: Tue, 22 Dec 2026 08:40:34 +0000
Message-ID: <605919.patch.fd2a1b320551@nixpkgs.nixlore.dev>
In-Reply-To: <605919@nixpkgs.nixlore.dev>
References: <605919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605919/commits/fd2a1b3205518e26c77a58e63071b87d4cc80315
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/revive/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/revive/package.nix b/pkgs/by-name/re/revive/package.nix
index 62352fc751e0..0210dd3ed93e 100644
--- a/pkgs/by-name/re/revive/package.nix
+++ b/pkgs/by-name/re/revive/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "revive";
-  version = "1.17.1";
+  version = "1.18.0";
 
   src = fetchFromGitHub {
     owner = "revive-lint";
     repo = "revive";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3s12X7DhTSXzipkvBRlpMuAitS+mcx2GiKTd0drYapQ=";
+    hash = "sha256-mUwsyTFv9vRFoB1Oeqk/NvE47MaqXmFPdNEVLMNjD4k=";
 
     postFetch = ''
       # The repository currently has a 'v1' and 'V1' directory.
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-zZWhcj8ZS0zUg3X43F+Umcw8NlUKrm/CXAedKchpuYE=";
+  vendorHash = "sha256-oUxWgu3frzbBFIkhv8a1hz3dNvTJ35F0cSr97JaEPl8=";
 
   # Only build the revive package at the root.
   subPackages = [ "." ];

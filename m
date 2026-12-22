From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runs-on-cli: 3.8.0 -> 3.8.1
Date: Tue, 22 Dec 2026 08:04:45 +0000
Message-ID: <605901.patch.d9776c70f8b6@nixpkgs.nixlore.dev>
In-Reply-To: <605901@nixpkgs.nixlore.dev>
References: <605901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605901/commits/d9776c70f8b65e6acfbb88ebf4e0b5dd9a0a556b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runs-on-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/runs-on-cli/package.nix b/pkgs/by-name/ru/runs-on-cli/package.nix
index 2cfda14da589..b7052f1c8b62 100644
--- a/pkgs/by-name/ru/runs-on-cli/package.nix
+++ b/pkgs/by-name/ru/runs-on-cli/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "runs-on-cli";
-  version = "3.8.0";
+  version = "3.8.1";
 
   src = fetchFromGitHub {
     owner = "runs-on";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K93WLzpniAD/YBd4R/hcPcFfoy1IS3ffrttmdDygZzM=";
+    hash = "sha256-O4BkHt86byXrY2B/v/7ZcdiS/WwSjd+Lax5qt3ChcYo=";
   };
 
   __structuredAttrs = true;
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
     sed -i -E 's/^(go [0-9]+\.[0-9]+)\.[0-9]+$/\1/' go.mod
   '';
 
-  vendorHash = "sha256-UzuBmzRHFDDC97VE5NmbKaQMPGzm296rrffmKPOAduk=";
+  vendorHash = "sha256-+tyU2gxHD62OwwmXxCTxswUYzGuFGzCc/Pb+P+SvxaM=";
 
   # Test spins up an httptest server, which needs a loopback bind
   __darwinAllowLocalNetworking = true;

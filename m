From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avalanchego: 1.14.2 -> 1.15.5
Date: Tue, 15 Sep 2026 10:47:43 +0000
Message-ID: <563539.patch.4b4b4dfd9e10@nixpkgs.nixlore.dev>
In-Reply-To: <563539@nixpkgs.nixlore.dev>
References: <563539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563539/commits/4b4b4dfd9e10bc61397d226c522b80cc8617645b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avalanchego/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/av/avalanchego/package.nix b/pkgs/by-name/av/avalanchego/package.nix
index 9c942675c085..eab6545eabe2 100644
--- a/pkgs/by-name/av/avalanchego/package.nix
+++ b/pkgs/by-name/av/avalanchego/package.nix
@@ -7,19 +7,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "avalanchego";
-  version = "1.14.2";
+  version = "1.15.5";
 
   src = fetchFromGitHub {
     owner = "ava-labs";
     repo = "avalanchego";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-W2doc8jwSzYpM+K74UONAkUun6tPhPJ0yCJ1a3J71IQ=";
+    hash = "sha256-CUP5c8A1LM60xeI7FR93Yt8kUOXdpu1ZybQ3SuRg6c8=";
   };
 
   # https://github.com/golang/go/issues/57529
   proxyVendor = true;
 
-  vendorHash = "sha256-frp74RENkkE3IFTCQvjZI+DNnv9vIKvcKvO/59vEpPI=";
+  vendorHash = "sha256-WLLs7cwSQLXWHW3F4QsSdv8xSBBJCxTZoqzsCxer55s=";
 
   subPackages = [ "main" ];
 

From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/35] terraform-landscape: add meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:14 +0000
Message-ID: <608806.patch.7333370f0843@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/7333370f08438268698ca8d6ff7a2286b5230719
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/te/terraform-landscape/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/te/terraform-landscape/package.nix b/pkgs/by-name/te/terraform-landscape/package.nix
index 152f4bd42e76..d6299f9bc97a 100644
--- a/pkgs/by-name/te/terraform-landscape/package.nix
+++ b/pkgs/by-name/te/terraform-landscape/package.nix
@@ -13,6 +13,7 @@ bundlerApp {
   passthru.updateScript = bundlerUpdateScript "terraform-landscape";
 
   meta = {
+    mainProgram = "landscape";
     description = "Improve Terraform's plan output to be easier to read and understand";
     homepage = "https://github.com/coinbase/terraform-landscape";
     license = with lib.licenses; asl20;

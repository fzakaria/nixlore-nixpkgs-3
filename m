From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gomi: 1.14.1 -> 1.14.2
Date: Tue, 22 Dec 2026 16:59:38 +0000
Message-ID: <606034.patch.bfaeee1f0d3d@nixpkgs.nixlore.dev>
In-Reply-To: <606034@nixpkgs.nixlore.dev>
References: <606034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606034/commits/bfaeee1f0d3d1f122a9ec412d111a1613e15ad5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gomi/package.nix b/pkgs/by-name/go/gomi/package.nix
index 70ed3a91c9cc..66e2afd869da 100644
--- a/pkgs/by-name/go/gomi/package.nix
+++ b/pkgs/by-name/go/gomi/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gomi";
-  version = "1.14.1";
+  version = "1.14.2";
 
   src = fetchFromGitHub {
     owner = "babarot";
     repo = "gomi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sf4zjyagdgo39rVXqGn7YvVP3SBbtwTX1dc47eWZpv8=";
+    hash = "sha256-xKZoS+AP7R5YuTrbLjmmDcxeof5QNQEraN+Mt4rzpQU=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
   subPackages = [ "." ];
 
   # Add version information fetched from the repository to ldflags.
-  # https://github.com/babarot/gomi/blob/v1.14.1/.goreleaser.yaml#L20-L22
+  # https://github.com/babarot/gomi/blob/v1.14.2/.goreleaser.yaml#L20-L22
   ldflags = [
     "-X main.version=v${finalAttrs.version}"
   ];

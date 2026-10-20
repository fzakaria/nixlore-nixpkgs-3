From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opkssh: 0.17.0 -> 0.21.0
Date: Tue, 20 Oct 2026 00:08:19 +0000
Message-ID: <576169.patch.03dcaf3da498@nixpkgs.nixlore.dev>
In-Reply-To: <576169@nixpkgs.nixlore.dev>
References: <576169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576169/commits/03dcaf3da4981a63b548c0a344a8a9d55f7b80a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opkssh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opkssh/package.nix b/pkgs/by-name/op/opkssh/package.nix
index 980dc438312b..eb0bc0302619 100644
--- a/pkgs/by-name/op/opkssh/package.nix
+++ b/pkgs/by-name/op/opkssh/package.nix
@@ -8,18 +8,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "opkssh";
-  version = "0.17.0";
+  version = "0.21.0";
 
   src = fetchFromGitHub {
     owner = "openpubkey";
     repo = "opkssh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7j0CDyEIStLge84PisnAZFG0C44fcU+6ebjF03GzazM=";
+    hash = "sha256-aT+uEIMwhNSnUwpnb1tMCXu4mlf9PkFMBLTOkjM+eeU=";
   };
 
   ldflags = [ "-X main.Version=${finalAttrs.version}" ];
 
-  vendorHash = "sha256-0UwEQBplwnH33h7vgW8gUZoK+Ruuwnru9/PmVEJqoes=";
+  vendorHash = "sha256-jvehNz6JR5vZrPI70GH4aBBcWkSko/VY4hy3YtSB9/g=";
 
   nativeInstallCheckInputs = [
     versionCheckHook

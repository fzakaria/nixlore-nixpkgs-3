From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deck: 1.70.2 -> 1.72.0
Date: Wed, 23 Dec 2026 05:56:43 +0000
Message-ID: <606287.patch.9b69b4def201@nixpkgs.nixlore.dev>
In-Reply-To: <606287@nixpkgs.nixlore.dev>
References: <606287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606287/commits/9b69b4def2011e46dd3220c100f8703e10110a82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deck/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/deck/package.nix b/pkgs/by-name/de/deck/package.nix
index d07c43376197..d94862252926 100644
--- a/pkgs/by-name/de/deck/package.nix
+++ b/pkgs/by-name/de/deck/package.nix
@@ -9,13 +9,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "deck";
-  version = "1.70.2";
+  version = "1.72.0";
 
   src = fetchFromGitHub {
     owner = "Kong";
     repo = "deck";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eQDkMnAg9JccPcyQjNVidN7LHg4ZAzmpfWReCf+K4rU=";
+    hash = "sha256-2Sk1D/csqPUYIh6V6YJzCaMZ04I0brVhQpZAuB0llHo=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
   ];
 
   proxyVendor = true; # darwin/linux hash mismatch
-  vendorHash = "sha256-s+Myezmm1nvnmxX8cz4Uv5IAK3TVN+L+Yi9EF6bsps0=";
+  vendorHash = "sha256-OafeCGFSCgf9gwPp4vkEFe6l1G8LnLzZDBL8RlAlctY=";
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd deck \

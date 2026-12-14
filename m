From: "axodentally" <24368475+Axolord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] teamviewer: 15.84.7 -> 15.84.8
Date: Mon, 14 Dec 2026 16:32:34 +0000
Message-ID: <602385.patch.37e1984b6f91@nixpkgs.nixlore.dev>
In-Reply-To: <602385@nixpkgs.nixlore.dev>
References: <602385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602385/commits/37e1984b6f912546193a8c58c319e024e3c90060
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teamviewer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/teamviewer/package.nix b/pkgs/by-name/te/teamviewer/package.nix
index 390a19f737fb..8d476c91442e 100644
--- a/pkgs/by-name/te/teamviewer/package.nix
+++ b/pkgs/by-name/te/teamviewer/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
     "dev"
   ];
-  version = "15.84.7";
+  version = "15.84.8";
 
   src =
     let
@@ -41,11 +41,11 @@ stdenv.mkDerivation (finalAttrs: {
     {
       x86_64-linux = fetchurl {
         url = "${base_url}/teamviewer_${finalAttrs.version}_amd64.deb";
-        hash = "sha256-k9y6KcCTCxzlsLM14OCBUPsuDaI/T5nCHENGwOzIF8o=";
+        hash = "sha256-bJM7E3tWighO7BKdkgPBQ02JLacrGhCgwEK/0Ny73h8=";
       };
       aarch64-linux = fetchurl {
         url = "${base_url}/teamviewer_${finalAttrs.version}_arm64.deb";
-        hash = "sha256-hXxVseYjJYd4NiRIIm1JOHy6WfK8cvmplANZBtT22vI=";
+        hash = "sha256-JlKm7cwBsBqCMQda8GJtfEy37tmVFhuEBuqN4SO6rJQ=";
       };
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");

From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sage: fix build with networkx 3.7
Date: Fri, 25 Dec 2026 20:31:52 +0000
Message-ID: <607369.patch.7c7bef491304@nixpkgs.nixlore.dev>
In-Reply-To: <607369@nixpkgs.nixlore.dev>
References: <607369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607369/commits/7c7bef4913048abc59c7e207da1d0fb417c4a37c
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sage/sage-src.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
index 267d87e89ace..8afdbaa14468 100644
--- a/pkgs/by-name/sa/sage/sage-src.nix
+++ b/pkgs/by-name/sa/sage/sage-src.nix
@@ -183,6 +183,13 @@ stdenv.mkDerivation (finalAttrs: {
     # work around https://github.com/scipy/scipy/issues/25471, which is
     # fixed as part of SciPy 1.18.1.
     ./patches/scipy-1_18-workaround.patch
+
+    # https://github.com/sagemath/sage/pull/42835, landed in 11.0.beta0
+    (fetchpatch2 {
+      name = "networkx-3.7-update.patch";
+      url = "https://github.com/sagemath/sage/commit/64641e6336635af61bc3216c747c70506817436a.patch?full_index=1";
+      hash = "sha256-qJoNqUKFWGjP6OkMlySjUIo2I3xEsT2n8B4mz7XkFqY=";
+    })
   ];
 
   patches = finalAttrs.nixPatches ++ finalAttrs.bugfixPatches ++ finalAttrs.packageUpgradePatches;

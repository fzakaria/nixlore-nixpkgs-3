From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xen: 4.22.0 -> 4.22.1
Date: Tue, 15 Dec 2026 01:15:34 +0000
Message-ID: <602595.patch.8c549488b056@nixpkgs.nixlore.dev>
In-Reply-To: <602595@nixpkgs.nixlore.dev>
References: <602595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602595/commits/8c549488b056ce7ab19bd1ac955f1b9b6f68b9fd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
(cherry picked from commit 44de23b2fad43183b41c8ffb4dfa21bf8f8979e9)
---
 pkgs/by-name/xe/xen/package.nix | 76 +--------------------------------
 1 file changed, 2 insertions(+), 74 deletions(-)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 63a1ff5b463e..28835cd2b895 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -189,7 +189,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xen";
-  version = "4.22.0";
+  version = "4.22.1";
 
   # This attribute can be overridden to correct the file paths in
   # `passthru` when building an unstable Xen.
@@ -201,78 +201,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./0001-makefile-efi-output-directory.patch
 
     (replaceVars ./0002-scripts-external-executable-calls.patch scriptDeps)
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa509.patch";
-      hash = "sha256-Ive95ewRsPe/Oq2NpqkcgXwKAi8pKJAF4eGQ9IkgM9A=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa510.patch";
-      hash = "sha256-RxCN2TMqeXVjHZhqxLvhWE40vUkD52RDYNyd9+6K9mA=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa511.patch";
-      hash = "sha256-y7TVcoXpeJoXnMOk1ESWyW53JbBTf8urrNYpwtmft/A=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa512-1.patch";
-      hash = "sha256-Xky7ddRSd1d+Y/voEmsyiyMsU7NX/WM2/yOviaLv5gU=";
-    })
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa512-2.patch";
-      hash = "sha256-4LgqC1F22kFjiVWgiSb1hZazbBF2Fziiif0Scv+ynho=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa514.patch";
-      hash = "sha256-Ez4IaQbsb27nmyfbrdUeuqaCLJY5YfkYS2Mh+Crlf2Q=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa515.patch";
-      hash = "sha256-p4/eNfnR/KL1QZ+6Ml4eWyMibXr1DEcBzhQ6XrKVVhM=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa516.patch";
-      hash = "sha256-k+3i0akBvIDz6EnEaas+tzzVFAD9/SAOpjBFA6WnDcA=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa517.patch";
-      hash = "sha256-3IyzQwK3+rM0BulhaAUBQCceLp/AuiXZSKMHaCkeMy8=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa518.patch";
-      hash = "sha256-/JGtNoreyCo7SNDVxCB9RuvpZLbWzJj8djcKp2jsEqE=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa519-1.patch";
-      hash = "sha256-vQAUDNcfSm4fKqdNGnfJzURSEji33lWAFXmZ4Q8ByMc=";
-    })
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa519-2.patch";
-      hash = "sha256-dycKGN8YptATwc2bF/q+GOx3pGm/GXIv5On0BJnUgDc=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa520.patch";
-      hash = "sha256-E2m+OOm7slNFV8t6Yhvbfn7FtBRE63GkCXMImQkDpnc=";
-    })
-
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa523-1.patch";
-      hash = "sha256-/qCwbfdTPceZHReFDgLTuj5maaMk+N3gv/gADnv34ag=";
-    })
-    (fetchpatch {
-      url = "https://xenbits.xenproject.org/xsa/xsa523-2.patch";
-      hash = "sha256-3b93RK4inVHFTVZjc5f1KSIbxpiPJah3MQ93wXSeVsM=";
-    })
   ]
   ++ optionals (versionOlder finalAttrs.version "4.21") [
     # Patch `libxl` to search for `qemu-system-i386` properly.
@@ -295,7 +223,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "xen-project";
     repo = "xen";
     tag = "RELEASE-${finalAttrs.version}";
-    hash = "sha256-airf4+QjornWQ9aH+cCpKzgVoLbsNduurXySDAv8clY=";
+    hash = "sha256-ux5mDeCIelxrbkoo3bsUXuXjbpAvqTkC8djzrl8B828=";
   };
 
   strictDeps = true;

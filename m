From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] xen: patch with XSA-534
Date: Fri, 18 Dec 2026 06:20:42 +0000
Message-ID: <604076.patch.00b47a32f55b@nixpkgs.nixlore.dev>
In-Reply-To: <604076@nixpkgs.nixlore.dev>
References: <604076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604076/commits/00b47a32f55bf0755330487590353b15f24e8af5
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

           Xen Security Advisory CVE-2026-142561 / XSA-534

                    x86: XPTI protection incomplete

Xen Page Table Isolation (XPTI) was introduced to mitigate the Meltdown
vulnerability (XSA-254, CVE-2017-5754).  When XPTI is active 64-bit PV
guests run on minimal page tables, to prevent them from obtaining
information pertaining to other guests by way of speculation.  However,
the current logic fails to hide the map-cache holding transient mappings
of pages with varying ownership.

Xen guests may be able to infer the contents of arbitrary host memory,
including memory assigned to other guests.

https://xenbits.xenproject.org/xsa/advisory-534.html

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 54ddf8062845..6e2626e59207 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -204,6 +204,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa533.patch";
       hash = "sha256-c/2fZk+64uQYK6QzdOB4bXycsdr8nY48KGy3Hl5Bi+Q=";
     })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa534.patch";
+      hash = "sha256-AeydVJQAPhKlEKtJGDzRbWMpinjZ3HqrW6FNecNKSJM=";
+    })
     (fetchpatch {
       url = "https://xenbits.xenproject.org/xsa/xsa542-4.22.patch";
       hash = "sha256-Qmwer2CHMlKe1SSFiyC48dpgBlhM0ViFkfWgtNITX5g=";

From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] xen: patch with XSA-534
Date: Thu, 31 Dec 2026 14:38:44 +0000
Message-ID: <609847.patch.baba25f059ad@nixpkgs.nixlore.dev>
In-Reply-To: <609847@nixpkgs.nixlore.dev>
References: <609847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609847/commits/baba25f059ad741d675c8e1480ef7bbb5e5c76f7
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

Not-cherry-picked-because: Separate patch for Xen 4.20. (master is on 4.22)

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 2487023e1442..d8331726d8d8 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -190,6 +190,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa533.patch";
       hash = "sha256-c/2fZk+64uQYK6QzdOB4bXycsdr8nY48KGy3Hl5Bi+Q=";
     })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa534-4.20.patch";
+      hash = "sha256-5pKRUnaiiDsV5N45ZfjqNLL2QnGacZJHfV8Yj96yoyA=";
+    })
     (fetchpatch {
       url = "https://xenbits.xenproject.org/xsa/xsa542-4.22.patch";
       hash = "sha256-Qmwer2CHMlKe1SSFiyC48dpgBlhM0ViFkfWgtNITX5g=";

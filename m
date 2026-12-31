From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] xen: patch with XSA-540
Date: Thu, 31 Dec 2026 14:40:57 +0000
Message-ID: <609850.patch.840c8d3dd6ed@nixpkgs.nixlore.dev>
In-Reply-To: <609850@nixpkgs.nixlore.dev>
References: <609850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609850/commits/840c8d3dd6edeafb02017e4d85c054efe2b500d1
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

           Xen Security Advisory CVE-2026-142560 / XSA-540

          x86: use-after-free of grant table v2 status frames

Grant tables come in two versions, and domains are permitted to freely
change between them (subject to certain constraints).  For domains to use
the facility, both the "normal" shared pages (applicable to v1 and v2) and
the "status" pages (applicable to v2 only) need to be mapped by the domain
into its address space.

When transitioning from v2 to v1, it's possible for domains to keep access
to the status pages after those are freed.  HVM/PVH domains can keep the
pages mapped in the p2m, while PV domains can keep stale TLB entries
pointing to them.

Additionally, HVM/PVH domains can trigger a BUG_ON() during the transition
from v2 -> v1.

A guest can retain access to memory it no longer owns.  This can lead to
privilege escalation, Denial of Service (DoS) affecting the entire host,
and information leaks.

https://xenbits.xenproject.org/xsa/advisory-540.html

Not-cherry-picked-because: Separate patch for Xen 4.20. (master is on 4.22)

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 122c98588789..d2c0146f7a8a 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -226,6 +226,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa539.patch";
       hash = "sha256-axESW5qTOWcJONs18iSDU63Od+VCsa6xCDdJ/DWCuoE=";
     })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa540-4.21.patch";
+      hash = "sha256-8JQtWMS7fGAaQ1H1Yu/Mj/2RdJ+tpePahctYMgqkP/Y=";
+    })
     (fetchpatch {
       url = "https://xenbits.xenproject.org/xsa/xsa542-4.22.patch";
       hash = "sha256-Qmwer2CHMlKe1SSFiyC48dpgBlhM0ViFkfWgtNITX5g=";

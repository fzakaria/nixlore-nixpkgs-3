From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] xen: patch with XSA-553
Date: Thu, 31 Dec 2026 14:41:04 +0000
Message-ID: <609850.patch.7a98d532dcaf@nixpkgs.nixlore.dev>
In-Reply-To: <609850@nixpkgs.nixlore.dev>
References: <609850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609850/commits/7a98d532dcaf8526ae8dc209e9c2b99c0a3497ea
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

           Xen Security Advisory CVE-2026-161219 / XSA-553

            x86: PV emulation may invoke NULL put-FPU hook

PV guests are typically permitted to write to their page tables, with
those writes being emulated by the hypervisor.  Use of Floating Point Unit
(FPU, aka x87) instructions to write to page tables is supposed to be
rejected.  The internal ordering of operations, unfortunately, would then
result in FPU usage to nevertheless be ended by invoking the respective
hook.  That hook, for PV page table emulation, is NULL, allowing the guest
to have code of its own (when placed at the very start of the address
space) invoked when the SMEP feature is not in use.

An unprivileged guest may be able to elevate its privileges to that of
the host.

https://xenbits.xen.org/xsa/advisory-553.html

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>

(cherry picked from commit 7ab60957768924720e57c8b84fee582b734d805f)
---
 pkgs/by-name/xe/xen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 5364326e2a89..55367e7535c0 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -258,6 +258,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa552/xsa552-4.22-2.patch";
       hash = "sha256-zi4+t382n6im3D0frXCOO8+3GvvOCU7h9DCxFNm2TQQ=";
     })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa553.patch";
+      hash = "sha256-0qq0x0ETuRJq2jxibZQSLjxDPCYQt2M+tEt1SehBJbk=";
+    })
     (fetchpatch {
       url = "https://xenbits.xenproject.org/xsa/xsa542-4.22.patch";
       hash = "sha256-Qmwer2CHMlKe1SSFiyC48dpgBlhM0ViFkfWgtNITX5g=";

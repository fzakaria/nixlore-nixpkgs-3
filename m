From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] xen: patch with XSA-553
Date: Sat, 02 Jan 2027 14:11:27 +0000
Message-ID: <610635.patch.7ab609577689@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/7ab60957768924720e57c8b84fee582b734d805f
X-GitHub-Login: imcvampire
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
---
 pkgs/by-name/xe/xen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 592106665a86..e4b0001830cf 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -256,6 +256,10 @@ stdenv.mkDerivation (finalAttrs: {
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

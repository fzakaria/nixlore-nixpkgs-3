From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] xen: patch with XSA-539
Date: Thu, 31 Dec 2026 14:38:48 +0000
Message-ID: <609847.patch.50aeb5ed99bf@nixpkgs.nixlore.dev>
In-Reply-To: <609847@nixpkgs.nixlore.dev>
References: <609847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609847/commits/50aeb5ed99bf7c9aacd36cbb8fb303eb1a1824a2
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

           Xen Security Advisory CVE-2026-119788 / XSA-539

             libxl: OoB write in libxl__ms_vm_genid_set()

The VM Generation ID lives at a fixed position in guest memory chosen by
hvmloader, but the HVM_PARAM which hvmloader uses to communicates the
location to the toolstack is generally writable by the guest kernel.

When libxl comes to update the Generation ID, it maps only a single page
of guest RAM, without checking whether the ID crosses a page boundary.

A malicious guest kernel can cause libxl to write up to 15 bytes
out-of-bounds.  libxl typically runs as a root process in dom0.

https://xenbits.xenproject.org/xsa/advisory-539.html

(cherry picked from commit 223a55ea12f4910af70bd6b82b63e2ef63314ff2)

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 5126192e8ad2..256fbdf4a8b0 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -206,6 +206,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa538.patch";
       hash = "sha256-kYLQTqJQudmLYi3bcOJv8vR7lD+t2DJtJzc5tYvoL2E=";
     })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa539.patch";
+      hash = "sha256-axESW5qTOWcJONs18iSDU63Od+VCsa6xCDdJ/DWCuoE=";
+    })
     (fetchpatch {
       url = "https://xenbits.xenproject.org/xsa/xsa542-4.22.patch";
       hash = "sha256-Qmwer2CHMlKe1SSFiyC48dpgBlhM0ViFkfWgtNITX5g=";

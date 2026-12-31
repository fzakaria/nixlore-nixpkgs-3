From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] xen: patch with XSA-537
Date: Thu, 31 Dec 2026 14:38:46 +0000
Message-ID: <609847.patch.72a149741715@nixpkgs.nixlore.dev>
In-Reply-To: <609847@nixpkgs.nixlore.dev>
References: <609847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609847/commits/72a1497417156d170b4beb85815bf113a84f37ee
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

           Xen Security Advisory CVE-2026-119786 / XSA-537

 x86: Incorrect IOMMU flushing in XENMEM_add_to_physmap and XEN_DMOP_relocate_memory

For HVM and PVH guests, Xen defers the IOMMU TLB flush done in
xenmem_add_to_physmap_one() to its caller xenmem_add_to_physmap() which is
used to implement XENMEM_add_to_physmap and XEN_DMOP_relocate_memory
hypercalls.  However the IOMMU flush done in xenmem_add_to_physmap() might
not be wide enough.

This may leave stale IOMMU TLB entries, allowing the guest access to memory
no longer assigned to it.

A guest can retain access to memory it no longer owns.  This can lead
to privilege escalation, Denial of Service (DoS) affecting the entire
host, and information leaks.

https://xenbits.xenproject.org/xsa/advisory-537.html

(cherry picked from commit 26ec395548c92fc27bb4e36c1a98bcc9f0c3beb4)

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 214065d61932..b688ceb16c0b 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -198,6 +198,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa536.patch";
       hash = "sha256-h+C9KjvHAZi/NID0Bi9RwPsr6H8qISgCPZAcIEVXXVQ=";
     })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa537.patch";
+      hash = "sha256-IcKpeMV3+hJ87YywwOdASpAuZPNYaiAFnjEINCH6y3Y=";
+    })
     (fetchpatch {
       url = "https://xenbits.xenproject.org/xsa/xsa542-4.22.patch";
       hash = "sha256-Qmwer2CHMlKe1SSFiyC48dpgBlhM0ViFkfWgtNITX5g=";

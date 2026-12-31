From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] xen: patch with XSA-538
Date: Thu, 31 Dec 2026 14:40:55 +0000
Message-ID: <609850.patch.82685297c3e5@nixpkgs.nixlore.dev>
In-Reply-To: <609850@nixpkgs.nixlore.dev>
References: <609850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609850/commits/82685297c3e5bfb911ecfcaee05a4defcc7ca6f8
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

           Xen Security Advisory CVE-2026-119787 / XSA-538

             x86/NPT: use-after-free due to GFN truncation

When descending NPT page tables, truncation of the incoming GFN can
occur, as it is expected that the upper bits are all zero.  Due to a
missing bounds check they may not be, resulting in P2M and IOMMU
mappings to potentially go out of sync: An entry may thus later be
removed from the P2M (as the authoritative source) wihtout also being
removed from the IOMMU page tables.

Privilege escalation, information leaks, and Denial of Services (DoD)
affecting the entire host are all possible.

https://xenbits.xenproject.org/xsa/advisory-538.html

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>

(cherry picked from commit 5d081e6605f48b8c38990b7e0fe054bd5d3bdef3)
---
 pkgs/by-name/xe/xen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index e6ef14c4a560..110e43331cb4 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -218,6 +218,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa537.patch";
       hash = "sha256-IcKpeMV3+hJ87YywwOdASpAuZPNYaiAFnjEINCH6y3Y=";
     })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa538.patch";
+      hash = "sha256-kYLQTqJQudmLYi3bcOJv8vR7lD+t2DJtJzc5tYvoL2E=";
+    })
     (fetchpatch {
       url = "https://xenbits.xenproject.org/xsa/xsa542-4.22.patch";
       hash = "sha256-Qmwer2CHMlKe1SSFiyC48dpgBlhM0ViFkfWgtNITX5g=";

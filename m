From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] xen: patch with XSA-538
Date: Thu, 31 Dec 2026 14:38:47 +0000
Message-ID: <609847.patch.ce8d6f0e6fa2@nixpkgs.nixlore.dev>
In-Reply-To: <609847@nixpkgs.nixlore.dev>
References: <609847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609847/commits/ce8d6f0e6fa2b76a2700085d88574f1d69d0d0a7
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

(cherry picked from commit 5d081e6605f48b8c38990b7e0fe054bd5d3bdef3)

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index b688ceb16c0b..5126192e8ad2 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -202,6 +202,10 @@ stdenv.mkDerivation (finalAttrs: {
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

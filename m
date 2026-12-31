From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] xen: patch with XSA-548
Date: Thu, 31 Dec 2026 14:40:59 +0000
Message-ID: <609850.patch.ae4faeed2980@nixpkgs.nixlore.dev>
In-Reply-To: <609850@nixpkgs.nixlore.dev>
References: <609850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609850/commits/ae4faeed2980afc5d130f2f8865c6e6a05db7f3b
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

           Xen Security Advisory CVE-2026-142565 / XSA-548

      x86: shared info page reference underflow on soft reset

The shared info page of a domain belongs to Xen, and is only freed on
domain destruction.  An HVM or PVH guest can map the page into its physical
address space and then release it again using XENMEM_decrease_reservation.
This drops the only reference held on the page, while Xen keeps using it.

When a soft reset is then performed on the domain, Xen attempts to take
a temporary reference on the shared info page.  It fails to notice that
no reference could be obtained, and drops one regardless.  The reference
count underflows, corrupting the state recorded for the page, and Xen
hits a BUG() check when the page is freed as part of destroying the
domain.

A malicious or buggy HVM or PVH guest kernel can crash the host, leading
to a Denial of Service (DoS) affecting the entire system.

https://xenbits.xenproject.org/xsa/advisory-548.html

(cherry picked from commit 8f72aa5647f9e7076b6f4ca669cca1e0b97aa0c0)

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 2c114657955e..24e82d9eacb1 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -234,6 +234,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa541.patch";
       hash = "sha256-Q5Id12Ctdf+MWxUdCwpvz3DTnRH8k6reWs3XkcVlPVI=";
     })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa548.patch";
+      hash = "sha256-jXvra7isrkeIgyBLxOxw8CoDZuGzv90x8yfE5B88Cvk=";
+    })
     (fetchpatch {
       url = "https://xenbits.xenproject.org/xsa/xsa542-4.22.patch";
       hash = "sha256-Qmwer2CHMlKe1SSFiyC48dpgBlhM0ViFkfWgtNITX5g=";

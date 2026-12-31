From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] xen: patch with XSA-541
Date: Thu, 31 Dec 2026 14:40:58 +0000
Message-ID: <609850.patch.785d0b61946e@nixpkgs.nixlore.dev>
In-Reply-To: <609850@nixpkgs.nixlore.dev>
References: <609850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609850/commits/785d0b61946e2107410b1c2623b88439d2c54018
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

           Xen Security Advisory CVE-2026-142562 / XSA-541

                    Arm: incorrect unmap of grants

On Arm, Xen does not check that the address given to
GNTTABOP_unmap_grant_ref is where the grant is mapped.  This allows a
domain to keep a granted page mapped in its second stage translation
after the grant has been released.

No reference to the page is held for such a left-over mapping, so the
page can be freed and re-used while the domain still has access to it.

A domain can retain access to memory it's no longer supposed to access.
This can lead to privilege escalation, Denial of Service (DoS) affecting
the entire host, and information leaks.

https://xenbits.xenproject.org/xsa/advisory-541.html

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>

(cherry picked from commit 8fd3b8e88dfc4af40adbcebb4846c5ba88b1476d)
---
 pkgs/by-name/xe/xen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 0fcab74e0962..3b6da90afbb6 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -230,6 +230,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa540.patch";
       hash = "sha256-sX5p70yzOF8pIBVL+HgoREBxOF2v60xmEmsXa6kW1As=";
     })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa541.patch";
+      hash = "sha256-Q5Id12Ctdf+MWxUdCwpvz3DTnRH8k6reWs3XkcVlPVI=";
+    })
     (fetchpatch {
       url = "https://xenbits.xenproject.org/xsa/xsa542-4.22.patch";
       hash = "sha256-Qmwer2CHMlKe1SSFiyC48dpgBlhM0ViFkfWgtNITX5g=";

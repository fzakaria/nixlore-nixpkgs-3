From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] xen: patch with XSA-536
Date: Thu, 31 Dec 2026 14:40:53 +0000
Message-ID: <609850.patch.260c35ccd64a@nixpkgs.nixlore.dev>
In-Reply-To: <609850@nixpkgs.nixlore.dev>
References: <609850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609850/commits/260c35ccd64a8108bf101b3715879135c35f83fe
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

           Xen Security Advisory CVE-2026-119784 / XSA-536

    init-dom0less: Xenstore entries written with wrong permissions

The init-dom0less helper is used to write Xenstore entries related to
domUs which have been started via the dom0less feature at system boot
directly by the hypervisor.

The Xenstore entries beneath the /local/domain path are all written
with the respective domain as the owner, resulting in those entries
being writable by the domUs owning them.  When a domain is created via
Xen tools, those entries will partially be owned by dom0, in order to
avoid the domUs being able to modify them.

The wrong permissions enable the domUs to modify entries which the Xen
tools rely on to be correct, e.g. the /local/domain/<domid>/name entry,
which is used by Xen tools to translate a domain name into a domid.

A domU started via the dom0less feature is able to make other domains
unmanageable via normal administration commands, or to gain access to
resources (e.g. disks) of other domains.

https://xenbits.xenproject.org/xsa/advisory-536.html

(cherry picked from commit d48dd572dbac6ef3773d8634915d1503b102ba6a)

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index c8c480de6d62..5c747fbb983d 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -210,6 +210,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa534-4.20.patch";
       hash = "sha256-5pKRUnaiiDsV5N45ZfjqNLL2QnGacZJHfV8Yj96yoyA=";
     })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa536.patch";
+      hash = "sha256-h+C9KjvHAZi/NID0Bi9RwPsr6H8qISgCPZAcIEVXXVQ=";
+    })
     (fetchpatch {
       url = "https://xenbits.xenproject.org/xsa/xsa542-4.22.patch";
       hash = "sha256-Qmwer2CHMlKe1SSFiyC48dpgBlhM0ViFkfWgtNITX5g=";

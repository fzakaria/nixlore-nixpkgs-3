From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] xen: patch with XSA-550
Date: Thu, 31 Dec 2026 14:38:53 +0000
Message-ID: <609847.patch.817dafeaee68@nixpkgs.nixlore.dev>
In-Reply-To: <609847@nixpkgs.nixlore.dev>
References: <609847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609847/commits/817dafeaee68e07189db13c3a604430dab474a85
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

           Xen Security Advisory CVE-2026-142567 / XSA-550

         x86: Compat XENMEM_increase_reservation can hit BUG()

Logic in compat_memory_op() takes the guest 32bit data format, converts
it to the 64bit format to pass to the native do_memory_op() hypercall,
then converts the results back to the guest's 32bit format.  One check
it makes is to confirm that no truncation has occurred.

Usage of the XENMEM_increase_reservation in 32bit HVM or PVH mode can
hit a stale check inside of Xen.

A buggy or malicious HVM or PVH guest can crash Xen, leading to a host
DoS.

https://xenbits.xenproject.org/xsa/advisory-550.html

(cherry picked from commit ad02f4533bd463b74a604267557343bd76dfb7a7)

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 1228016aba92..527e951d414e 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -226,6 +226,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa549.patch";
       hash = "sha256-v5/sc0YYkvzMNHq6V8BSGlWkZEsD3w8hJPuNlW4yMpI=";
     })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa550.patch";
+      hash = "sha256-r/MNk4RbQDs86pytTowJ0is0JgJztLz5E7g577WsPt4=";
+    })
     (fetchpatch {
       url = "https://xenbits.xenproject.org/xsa/xsa542-4.22.patch";
       hash = "sha256-Qmwer2CHMlKe1SSFiyC48dpgBlhM0ViFkfWgtNITX5g=";

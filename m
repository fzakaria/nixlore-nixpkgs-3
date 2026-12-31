From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] xen: patch with XSA-549
Date: Thu, 31 Dec 2026 14:41:00 +0000
Message-ID: <609850.patch.f9e1cef1bd52@nixpkgs.nixlore.dev>
In-Reply-To: <609850@nixpkgs.nixlore.dev>
References: <609850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609850/commits/f9e1cef1bd522f931baa87883062d0746b696f30
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

           Xen Security Advisory CVE-2026-142566 / XSA-549

           x86: HVM guest emulated MMIO access may crash Xen

Guest accesses starting within the emulated virtual IO-APIC MMIO window
but extending past its end will result in a NULL de-reference, crashing
Xen.

Userspace guest accesses crossing any emulated MMIO boundary may crash
the VM.

A malicious HVM guest can crash the hypervisor, causing Denial of Service
(DoS) affecting the entire host.

https://xenbits.xenproject.org/xsa/advisory-549.html

(cherry picked from commit 717a6d79ced3f3a63c011157be129434874b8afc)

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 24e82d9eacb1..642f6e37633e 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -238,6 +238,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa548.patch";
       hash = "sha256-jXvra7isrkeIgyBLxOxw8CoDZuGzv90x8yfE5B88Cvk=";
     })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa549.patch";
+      hash = "sha256-v5/sc0YYkvzMNHq6V8BSGlWkZEsD3w8hJPuNlW4yMpI=";
+    })
     (fetchpatch {
       url = "https://xenbits.xenproject.org/xsa/xsa542-4.22.patch";
       hash = "sha256-Qmwer2CHMlKe1SSFiyC48dpgBlhM0ViFkfWgtNITX5g=";

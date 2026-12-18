From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] xen: patch with XSA-552
Date: Fri, 18 Dec 2026 06:20:53 +0000
Message-ID: <604076.patch.da1723d89c0a@nixpkgs.nixlore.dev>
In-Reply-To: <604076@nixpkgs.nixlore.dev>
References: <604076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604076/commits/da1723d89c0a0c51857552562bc7d2de76c7cfe1
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

           Xen Security Advisory CVE-2026-142569 / XSA-552

    x86: race between update and replacement of a vCPU's time area

x86 guests can register, for each vCPU, an area of their memory which
Xen keeps updated with time information.  A guest can modify the
registration for one vCPU from another vCPU, resulting in an update to
the time information in the area.  If multiple modifications rate, the
new contents can be written into an address which has been unmapped, or
reused for a new purpose.

A malicious guest may be able to crash Xen, causing Denial of Service
(DoS) affecting the entire host.  Privilege escalation and information
leaks cannot be ruled out.

https://xenbits.xenproject.org/xsa/advisory-552.html

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index f56134bc9879..4234be87df38 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -248,6 +248,14 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa551.patch";
       hash = "sha256-oBPu25Wmv3/Rvsh0tarX2Ukuauu8C2r/JefmR8Uf/tg=";
     })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa552/xsa552-4.22-1.patch";
+      hash = "sha256-6UjqnbAc3s/MO7WShBpOHQ5N12zTW8jcdAHCC1HGlL0=";
+    })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa552/xsa552-4.22-2.patch";
+      hash = "sha256-zi4+t382n6im3D0frXCOO8+3GvvOCU7h9DCxFNm2TQQ=";
+    })
     (fetchpatch {
       url = "https://xenbits.xenproject.org/xsa/xsa542-4.22.patch";
       hash = "sha256-Qmwer2CHMlKe1SSFiyC48dpgBlhM0ViFkfWgtNITX5g=";

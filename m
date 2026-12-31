From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] xen: patch with XSA-552
Date: Thu, 31 Dec 2026 14:38:55 +0000
Message-ID: <609847.patch.9ca791cdd6fa@nixpkgs.nixlore.dev>
In-Reply-To: <609847@nixpkgs.nixlore.dev>
References: <609847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609847/commits/9ca791cdd6fa1943d1225d42c6e1693acb49dfd5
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

Not-cherry-picked-because: Separate patch for Xen 4.20. (master is on 4.22)

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 4b85d3c47d56..95125897188b 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -234,6 +234,14 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa551-4.20.patch";
       hash = "sha256-PSRJDWNaifGX1xyFdLmdT4e9883uf9zQZCUIn925DEg=";
     })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa552/xsa552-4.20-1.patch";
+      hash = "sha256-mO5oFL+67uHJcEXE3gId2+8nEUVGGk3uUE3dedKhQbY=";
+    })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa552/xsa552-4.20-2.patch";
+      hash = "sha256-X8CSFz6bEFAl+GEYsVKT4FbcJnjvT14zdzUE/GWlw6M=";
+    })
     (fetchpatch {
       url = "https://xenbits.xenproject.org/xsa/xsa542-4.22.patch";
       hash = "sha256-Qmwer2CHMlKe1SSFiyC48dpgBlhM0ViFkfWgtNITX5g=";

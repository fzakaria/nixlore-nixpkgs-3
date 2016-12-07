From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] xen: Patch for CVE-2016-9385, CVE-2016-9377, and CVE-2016-9378
Date: Wed, 07 Dec 2016 12:26:14 +0000
Message-ID: <20973.patch.86da9839b171@nixpkgs.nixlore.dev>
In-Reply-To: <20973@nixpkgs.nixlore.dev>
References: <20973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20973/commits/86da9839b17127c0ca474dc56a58717160bbcc6c
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/xen/4.5.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/xen/4.5.nix b/pkgs/applications/virtualization/xen/4.5.nix
index 271ab7e7fe96..e7a46a24965d 100644
--- a/pkgs/applications/virtualization/xen/4.5.nix
+++ b/pkgs/applications/virtualization/xen/4.5.nix
@@ -1,4 +1,4 @@
-{ callPackage, fetchurl, fetchgit, ... } @ args:
+{ callPackage, fetchurl, fetchpatch, fetchgit, ... } @ args:
 
 let
   # Xen 4.5.5
@@ -54,7 +54,23 @@ let
 
     xenPatches = [ ./0001-libxl-Spice-image-compression-setting-support-for-up.patch
                    ./0002-libxl-Spice-streaming-video-setting-support-for-upst.patch
-                   ./0003-Add-qxl-vga-interface-support-for-upstream-qem.patch ];
+                   ./0003-Add-qxl-vga-interface-support-for-upstream-qem.patch
+                   (fetchpatch {
+                     url = "https://bugzilla.redhat.com/attachment.cgi?id=1218547";
+                     name = "CVE-2016-9385.patch";
+                     sha256 = "0l5drg862708ngy49jl65vmv6iwxlm7h8b4vabnffc2496f2gbwk";
+                   })
+                   (fetchpatch {
+                     url = "https://bugzilla.redhat.com/attachment.cgi?id=1218536";
+                     name = "CVE-2016-9377-CVE-2016-9378-part1.patch";
+                     sha256 = "1dy8xvnkdvc44ywzzlswmkljjva44c0ndw7538iicr3qyf0244n4";
+                   })
+                   (fetchpatch {
+                     url = "https://bugzilla.redhat.com/attachment.cgi?id=1218537";
+                     name = "CVE-2016-9377-CVE-2016-9378-part2.patch";
+                     sha256 = "0iz36s2w6bh5h9i1a9gj1c748fq1dj90kcg2yzld1m26qx21qrr5";
+                   })
+                 ];
   };
 
 in callPackage ./generic.nix (args // { xenConfig=xenConfig; })

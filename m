From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] xen: patch with XSA-551
Date: Fri, 18 Dec 2026 06:20:52 +0000
Message-ID: <604076.patch.275d9e7b0eb8@nixpkgs.nixlore.dev>
In-Reply-To: <604076@nixpkgs.nixlore.dev>
References: <604076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604076/commits/275d9e7b0eb84bc1e21d8989da6c8806ddd586c1
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

           Xen Security Advisory CVE-2026-142568 / XSA-551

     x86/pv: NULL cpu_policy pointer dereference during emulation

Xen uses the x86 emulator for various cases when a PV guest hits a
fault.  Two paths did not set up the input state for the emulator
correctly, causing the emulator to fall over a NULL pointer.

A buggy or malicious PV guest can crash Xen, leading to a host DoS.

https://xenbits.xenproject.org/xsa/advisory-551.html

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index ab265996f46d..f56134bc9879 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -244,6 +244,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa550.patch";
       hash = "sha256-r/MNk4RbQDs86pytTowJ0is0JgJztLz5E7g577WsPt4=";
     })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa551.patch";
+      hash = "sha256-oBPu25Wmv3/Rvsh0tarX2Ukuauu8C2r/JefmR8Uf/tg=";
+    })
     (fetchpatch {
       url = "https://xenbits.xenproject.org/xsa/xsa542-4.22.patch";
       hash = "sha256-Qmwer2CHMlKe1SSFiyC48dpgBlhM0ViFkfWgtNITX5g=";

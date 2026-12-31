From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] xen: patch with XSA-551
Date: Thu, 31 Dec 2026 14:41:02 +0000
Message-ID: <609850.patch.e6df62d2dadc@nixpkgs.nixlore.dev>
In-Reply-To: <609850@nixpkgs.nixlore.dev>
References: <609850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609850/commits/e6df62d2dadc42857b176a178d940e19452dd3e3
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

(cherry picked from commit 275d9e7b0eb84bc1e21d8989da6c8806ddd586c1)
---
 pkgs/by-name/xe/xen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 1d41aa21fac4..9811e20b3d21 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -246,6 +246,10 @@ stdenv.mkDerivation (finalAttrs: {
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

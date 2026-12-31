From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] xen: patch with XSA-551
Date: Thu, 31 Dec 2026 14:38:54 +0000
Message-ID: <609847.patch.a11a530246ab@nixpkgs.nixlore.dev>
In-Reply-To: <609847@nixpkgs.nixlore.dev>
References: <609847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609847/commits/a11a530246abb5bf26104989c710cc663880ebaa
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

Not-cherry-picked-because: Separate patch for Xen 4.20. (master is on 4.22)

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 527e951d414e..4b85d3c47d56 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -230,6 +230,10 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://xenbits.xenproject.org/xsa/xsa550.patch";
       hash = "sha256-r/MNk4RbQDs86pytTowJ0is0JgJztLz5E7g577WsPt4=";
     })
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa551-4.20.patch";
+      hash = "sha256-PSRJDWNaifGX1xyFdLmdT4e9883uf9zQZCUIn925DEg=";
+    })
     (fetchpatch {
       url = "https://xenbits.xenproject.org/xsa/xsa542-4.22.patch";
       hash = "sha256-Qmwer2CHMlKe1SSFiyC48dpgBlhM0ViFkfWgtNITX5g=";

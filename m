From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] xen: patch with XSA-533
Date: Fri, 18 Dec 2026 06:20:41 +0000
Message-ID: <604076.patch.2db6e7d2d33e@nixpkgs.nixlore.dev>
In-Reply-To: <604076@nixpkgs.nixlore.dev>
References: <604076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604076/commits/2db6e7d2d33e50324fd918de5c3bf4e5fd61676d
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

           Xen Security Advisory CVE-2026-119785 / XSA-533

        Xenstore-stubdom: UB in xen-9pfsd can break live update

Xenstore-stubdom uses xen-9pfsd as a file backend during live update.
For writing data, xen-9pfsd is using memcpy() to copy the data to be
written with potentially overlapping source and destination areas.  This
is undefined behavior for memcpy().

Depending on the used libc implementation, either a crash of Xenstore
or clobbered Xenstore data might happen during a live update operation
of Xenstore-stubdom, causing a DoS of the host regarding further domain
administration actions.

https://xenbits.xenproject.org/xsa/advisory-533.html

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 92eb49952d91..54ddf8062845 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -200,6 +200,10 @@ stdenv.mkDerivation (finalAttrs: {
 
     (replaceVars ./0002-scripts-external-executable-calls.patch scriptDeps)
 
+    (fetchpatch {
+      url = "https://xenbits.xenproject.org/xsa/xsa533.patch";
+      hash = "sha256-c/2fZk+64uQYK6QzdOB4bXycsdr8nY48KGy3Hl5Bi+Q=";
+    })
     (fetchpatch {
       url = "https://xenbits.xenproject.org/xsa/xsa542-4.22.patch";
       hash = "sha256-Qmwer2CHMlKe1SSFiyC48dpgBlhM0ViFkfWgtNITX5g=";

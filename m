From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wget: add upstream fixes for CVE-2026-58469 patch regression
Date: Sat, 02 Jan 2027 02:10:39 +0000
Message-ID: <610397.patch.aa6b04fdd280@nixpkgs.nixlore.dev>
In-Reply-To: <610397@nixpkgs.nixlore.dev>
References: <610397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610397/commits/aa6b04fdd280ea24c70f6138cb1b0dda90e2d966
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream security patch 37a40fcb for CVE-2026-58469 added in nixpkgs
PR #539576 introduced a correctness regression. This adds the upstream
follow-up patches addressing it.
---
 pkgs/by-name/wg/wget/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/wg/wget/package.nix b/pkgs/by-name/wg/wget/package.nix
index c5435366569a..3080b3c1910a 100644
--- a/pkgs/by-name/wg/wget/package.nix
+++ b/pkgs/by-name/wg/wget/package.nix
@@ -49,6 +49,16 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.com/gnuwget/wget/-/commit/37a40fcb450153f69537c7cbc2a7a4fb0b6f7826.patch";
       hash = "sha256-lkHQufl8XFZ1Ig8EoRUw3JuCgDPQod9PKAIsTBWzvm4=";
     })
+    (fetchpatch {
+      name = "fix-cve-2026-58469-regression";
+      url = "https://gitlab.com/gnuwget/wget/-/commit/7b1cdecc49bc77bde220fc575c8a00386c3f3bcf.patch";
+      hash = "sha256-Y+1+MRFSVP3h07A/teDbq6FWWEEZ8X6yEBojvSZrE1k=";
+    })
+    (fetchpatch {
+      name = "fix-cve-2026-58469-missing-include";
+      url = "https://gitlab.com/gnuwget/wget/-/commit/82d945ff5dc9942b78b2bf736aac298c24fe00a1.patch";
+      hash = "sha256-p/evCkT/6c6AwJJo4I958F7P/X2HV+w/cZyjcAY6ePY=";
+    })
     (fetchpatch {
       name = "fix-cve-2026-58472";
       url = "https://gitlab.com/gnuwget/wget/-/commit/dd692d9cea5335b181d877ae917fe6e75587a812.patch";

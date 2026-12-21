From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.buildTopkgPackage: enable structuredAttrs, warn on redundant attrs
Date: Mon, 21 Dec 2026 14:41:43 +0000
Message-ID: <605566.patch.f5b3938b7d95@nixpkgs.nixlore.dev>
In-Reply-To: <605566@nixpkgs.nixlore.dev>
References: <605566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605566/commits/f5b3938b7d95fa8922c62e2d1660d5c4112f3b64
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md |  2 ++
 pkgs/build-support/ocaml/topkg.nix   | 14 +++++++++++++-
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 9638d0ec3e0a..83c40fadc517 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -42,6 +42,8 @@
 
 - `renovate` has been updated to major version 45, which contains breaking changes. See the [upstream release notes](https://github.com/renovatebot/renovate/releases/tag/45.0.0).
 
+- `buildDunePackage`, `buildOasisPackage` and `buildTopkgPackage` now enable `__structuredAttrs`.
+
 - `nitrotpm-tools` has been updated from 1.1.2 to 2.0.0, which contains several breaking changes:
   - `nitro-tpm-attest` now needs the kernel resource manager `/dev/tpmrm0`, and `TPM_RESOURCE_MANAGER_DEVICE` sets its path.
   - On kernels before 6.3, `nitro-tpm-attest` also needs `/dev/tpm0`, and `TPM_DEVICE` now only sets the path of this device.
diff --git a/pkgs/build-support/ocaml/topkg.nix b/pkgs/build-support/ocaml/topkg.nix
index 779b45fb4f33..9fc0b3b1131d 100644
--- a/pkgs/build-support/ocaml/topkg.nix
+++ b/pkgs/build-support/ocaml/topkg.nix
@@ -26,7 +26,7 @@ else
 
       dontAddStaticConfigureFlags = true;
       configurePlatforms = [ ];
-      strictDeps = true;
+
       inherit (topkg) buildPhase installPhase;
 
     }
@@ -44,6 +44,18 @@ else
       ++ nativeBuildInputs;
       buildInputs = [ topkg ] ++ buildInputs;
 
+      __structuredAttrs =
+        if args ? structuredAttrs then
+          lib.warn "Explicitly setting `__structuredAttrs` for ocaml${ocaml.version}-${pname}-${version} via buildTopkgPackage has no effect" true
+        else
+          true;
+
+      strictDeps =
+        if args ? strictDeps then
+          lib.warn "Explicitly setting `strictDeps` for ocaml${ocaml.version}-${pname}-${version} via buildTopkgPackage has no effect" true
+        else
+          true;
+
       meta = (args.meta or { }) // {
         platforms = args.meta.platforms or ocaml.meta.platforms;
       };

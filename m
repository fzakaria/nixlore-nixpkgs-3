From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] ocamlPackages.buildTopkgPackage: enable structuredAttrs, force strictDeps, warn on redundant attrs
Date: Mon, 21 Dec 2026 14:41:43 +0000
Message-ID: <605566.patch.316706db0ce0@nixpkgs.nixlore.dev>
In-Reply-To: <605566@nixpkgs.nixlore.dev>
References: <605566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605566/commits/316706db0ce0191c760699c8ea92c7a5e94cac2d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221144143.U8bsMa94lizOMgQkwzQDiDSvxRwE1eT2nzOvKyVZL9o@z>

---
 pkgs/build-support/ocaml/topkg.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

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

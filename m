From: =?utf-8?q?Roberto_Di_Remigio_Eik=C3=A5s?= <roberto@totaltrash.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oleafly: 0.4.15 -> 0.5.0
Date: Wed, 02 Dec 2026 13:38:45 +0000
Message-ID: <596607.patch.9dbf5b365c7b@nixpkgs.nixlore.dev>
In-Reply-To: <596607@nixpkgs.nixlore.dev>
References: <596607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596607/commits/9dbf5b365c7b0439c169b9d8cbd1605b0d336c71
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi:gpt-6.2-sol/high
---
 pkgs/by-name/ol/oleafly/bundled-notices.nix        |  5 +++++
 .../by-name/ol/oleafly/generic-llamacpp-icon.patch | 14 +++++++-------
 pkgs/by-name/ol/oleafly/package.nix                |  6 +++---
 pkgs/by-name/ol/oleafly/tests.nix                  |  2 +-
 4 files changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ol/oleafly/bundled-notices.nix b/pkgs/by-name/ol/oleafly/bundled-notices.nix
index fc3757d89abd..f1b27ede750b 100644
--- a/pkgs/by-name/ol/oleafly/bundled-notices.nix
+++ b/pkgs/by-name/ol/oleafly/bundled-notices.nix
@@ -71,6 +71,11 @@
     url = "https://raw.githubusercontent.com/hunspell/hunspell/v1.6.2/COPYING.MPL";
     hash = "sha256-U2kqLtbGosbsmzLdC4IN+ukeCh/N9iXKntC9+HBfzE8=";
   };
+  # The frontend embeds Grommet Icons’ DocumentPdf SVG path.
+  "grommet-icons/LICENSE" = fetchurl {
+    url = "https://raw.githubusercontent.com/grommet/grommet-icons/cc3aaff574902efbfcdb602f80888cccf0cba546/LICENSE";
+    hash = "sha256-jO2TN01RfT9n3VvwOMezEDZ/roEk9IDGiBJr/bAuxAs=";
+  };
   "unimath/LPPL-1.3c.txt" = fetchurl {
     url = "https://www.latex-project.org/lppl/lppl-1-3c.txt";
     hash = "sha256-wa5uF5ptKLvVxIP7rMdErMdeki1ZgoHcM5CqsmEm4WM=";
diff --git a/pkgs/by-name/ol/oleafly/generic-llamacpp-icon.patch b/pkgs/by-name/ol/oleafly/generic-llamacpp-icon.patch
index 48ac4de2a31d..d19455fbbd91 100644
--- a/pkgs/by-name/ol/oleafly/generic-llamacpp-icon.patch
+++ b/pkgs/by-name/ol/oleafly/generic-llamacpp-icon.patch
@@ -1,18 +1,18 @@
 --- a/src/components/ai/ProviderLogo.tsx
 +++ b/src/components/ai/ProviderLogo.tsx
-@@ -17,7 +17,7 @@
-   Volcengine,
- } from "@lobehub/icons";
+@@ -15,7 +15,7 @@
+ import SiliconCloud from "@lobehub/icons/es/SiliconCloud/components/Color";
+ import Volcengine from "@lobehub/icons/es/Volcengine/components/Color";
  import type { IconType } from "@lobehub/icons";
 -import { LlamaCppBrandIcon } from "@/components/settings/IntegrationBrandIcons";
 +import { Server } from "lucide-react";
  
- // Provider id -> lobe icon. Brands that ship a distinct multi-color mark use
- // their `.Color` subcomponent; brands whose official mark is already a
-@@ -55,7 +55,7 @@
+ // Kimi's colour mark draws a white K that vanishes on light themes.
+ const ICONS: Record<string, IconType> = {
+@@ -48,7 +48,7 @@
  export function ProviderLogo({ providerId, size = 18 }: Readonly<{ providerId: string; size?: number }>) {
    const Icon = ICONS[providerId];
-   if (Icon) return <Icon size={size} />;
+   if (Icon) return <Icon aria-hidden size={size} />;
 -  if (providerId === "llamacpp") return <LlamaCppBrandIcon size={size} className="shrink-0 text-foreground" />;
 +  if (providerId === "llamacpp") return <Server size={size} className="shrink-0 text-foreground" aria-hidden="true" />;
    const letter = (providerId.trim()[0] ?? "?").toUpperCase();
diff --git a/pkgs/by-name/ol/oleafly/package.nix b/pkgs/by-name/ol/oleafly/package.nix
index 76cf3f170267..0b695ae98147 100644
--- a/pkgs/by-name/ol/oleafly/package.nix
+++ b/pkgs/by-name/ol/oleafly/package.nix
@@ -83,7 +83,7 @@ assert lib.assertMsg (
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oleafly";
-  version = "0.4.15";
+  version = "0.5.0";
 
   __structuredAttrs = true;
 
@@ -91,7 +91,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Oleafly";
     repo = "Oleafly";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bV56aD+qFKb8YLmu7tpD31ATVMrPeIxVUPBHaCVKzyQ=";
+    hash = "sha256-Irv3vLUfN1j0eS/InU9t61KTgdS7ho4woCh2hYQIf3Y=";
   };
 
   patches = [
@@ -102,7 +102,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./sqlite-foreign-keys.patch
   ];
 
-  cargoHash = "sha256-gObETnZs8yACQl2+kmV3a23kGdnyTtFR0w7Yl3qnkbE=";
+  cargoHash = "sha256-UUd3ZZ2yzYwc21B7W3GgEBIbd5j/ny92ZhHmIvEL6mo=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
diff --git a/pkgs/by-name/ol/oleafly/tests.nix b/pkgs/by-name/ol/oleafly/tests.nix
index c8075e8689dc..386dffcf8438 100644
--- a/pkgs/by-name/ol/oleafly/tests.nix
+++ b/pkgs/by-name/ol/oleafly/tests.nix
@@ -38,7 +38,7 @@ runCommand "oleafly-install-check"
     test ! -e "$bundleLicenses/pandoc-3.9.0.2-SOURCE.md"
     test ! -e "$bundleLicenses/tinymist-0.15.8-LICENSE"
 
-    for notice in d2/LICENSE harper.js/LICENSE pdfjs-dist/LICENSE \
+    for notice in d2/LICENSE grommet-icons/LICENSE harper.js/LICENSE pdfjs-dist/LICENSE \
       pdfjs-dist/wasm/LICENSE_JBIG2 pdfjs-dist/wasm/LICENSE_OPENJPEG \
       pdfjs-dist/wasm/LICENSE_QCMS SOURCES.md \
       excalidraw/{LICENSE,harfbuzzjs-LICENSE,harfbuzz-COPYING,fonteditor-core-LICENSE,woff2-LICENSE,brotli-LICENSE} \

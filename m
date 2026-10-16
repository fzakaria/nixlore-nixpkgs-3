From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] bulwark: 1.14.2 -> 1.25.1
Date: Fri, 16 Oct 2026 17:47:12 +0000
Message-ID: <574920.patch.12ab35655308@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/12ab356553086a716f97ed46fe77925e469059c8
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261016174712.b15oFZxDokNWIf3DmEMyVAVEMvoMQeJhHOgd_VEfxXo@z>

---
 pkgs/by-name/bu/bulwark/01-localfont.patch | 23 +++-------------------
 pkgs/by-name/bu/bulwark/package.nix        |  9 ++++++---
 2 files changed, 9 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/bu/bulwark/01-localfont.patch b/pkgs/by-name/bu/bulwark/01-localfont.patch
index 25f91cc1c5e3..66d49f0a0e1d 100644
--- a/pkgs/by-name/bu/bulwark/01-localfont.patch
+++ b/pkgs/by-name/bu/bulwark/01-localfont.patch
@@ -1,33 +1,16 @@
 diff --git a/app/(main)/layout.tsx b/app/(main)/layout.tsx
-index 445e20cb..c05cc89e 100644
+index 698ffa739..cad99e95e 100644
 --- a/app/(main)/layout.tsx
 +++ b/app/(main)/layout.tsx
 @@ -1,6 +1,6 @@
  import type { Metadata, Viewport } from "next";
  import { getLocaleDirection } from "@/i18n/direction";
--import { Geist, Geist_Mono, Hanken_Grotesk } from "next/font/google";
+-import { Hanken_Grotesk } from "next/font/google";
 +import localFont from "next/font/local";
  import { headers } from "next/headers";
  import { getLocale, getTranslations } from "next-intl/server";
  import { ServiceWorkerRegistration } from "@/components/service-worker-registration";
-@@ -30,22 +30,22 @@ async function resolveRequestLocale(): Promise<string> {
-   return seg ?? (await getLocale());
- }
- 
--const geistSans = Geist({
-+const geistSans = localFont({
-+  src: '../fonts/Geist.ttf',
-   variable: "--font-geist-sans",
--  subsets: ["latin"],
- });
- 
--const geistMono = Geist_Mono({
-+const geistMono = localFont({
-+  src: '../fonts/Geist.ttf',
-   variable: "--font-geist-mono",
--  subsets: ["latin"],
- });
- 
+@@ -48,9 +48,9 @@ async function resolveRequestLocale(): Promise<string> {
  // The "Flat fields" theme's family. Not preloaded and no metric-adjusted
  // fallback: the file is only fetched once that theme renders text in it, and
  // scripts Hanken does not cover fall through to the theme's system stack.
diff --git a/pkgs/by-name/bu/bulwark/package.nix b/pkgs/by-name/bu/bulwark/package.nix
index 535a50344026..66637f1caf09 100644
--- a/pkgs/by-name/bu/bulwark/package.nix
+++ b/pkgs/by-name/bu/bulwark/package.nix
@@ -10,13 +10,13 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "bulwark";
-  version = "1.14.2";
+  version = "1.25.1";
 
   src = fetchFromGitHub {
     owner = "bulwarkmail";
     repo = "webmail";
     tag = finalAttrs.version;
-    hash = "sha256-fVYFas6YWt3IEXPFodduTLDk4jtGUaZpgSGXP7yUZcQ=";
+    hash = "sha256-GF58GIBR6sm04LwLNXoH+zNgIy/OzOge4hK2kSEp8Ns=";
     leaveDotGit = true;
     postFetch = ''
       cd "$out"
@@ -24,7 +24,7 @@ buildNpmPackage (finalAttrs: {
       find "$out" -name .git -print0 | xargs -0 rm -rf
     '';
   };
-  npmDepsHash = "sha256-0a/41q/e7h6FdBSJKhVPBHxEFsUdPLaA4yIpptBeQIU=";
+  npmDepsHash = "sha256-NBoSJe5rOPOVdrtaojM5WIC9DxRqp0mAhsNBvcU+qAo=";
 
   strictDeps = true;
 
@@ -50,6 +50,9 @@ buildNpmPackage (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
+    node scripts/build-pst-worker.mjs
+    node scripts/build-store-worker.mjs
+    node scripts/build-plugin-sandbox.mjs
     NEXT_TELEMETRY_DISABLED=1 GIT_COMMIT=$(cat COMMIT) node_modules/.bin/next build --webpack
 
     runHook postBuild

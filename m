From: "Santhosh Raju" <santhosh.raju@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] zitadel-login: init at 4.23.2
Date: Thu, 31 Dec 2026 20:53:45 +0000
Message-ID: <609953.patch.38bc040169e3@nixpkgs.nixlore.dev>
In-Reply-To: <609953@nixpkgs.nixlore.dev>
References: <609953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609953/commits/38bc040169e3c104519ea2e933d0b21b5afd7a09
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231205345.te8azwHsBNKFVhD9zu6KesfcHAVImSknDpIn7s7UbMM@z>

Assisted-by: Claude Code (Claude Fable 5.2)
---
 pkgs/by-name/zi/zitadel-login/package.nix     | 113 ++++++++++++++++++
 .../zitadel-login/use-local-lato-font.patch   |  23 ++++
 2 files changed, 136 insertions(+)
 create mode 100644 pkgs/by-name/zi/zitadel-login/package.nix
 create mode 100644 pkgs/by-name/zi/zitadel-login/use-local-lato-font.patch

diff --git a/pkgs/by-name/zi/zitadel-login/package.nix b/pkgs/by-name/zi/zitadel-login/package.nix
new file mode 100644
index 000000000000..d957e1c8579c
--- /dev/null
+++ b/pkgs/by-name/zi/zitadel-login/package.nix
@@ -0,0 +1,113 @@
+{
+  lib,
+  stdenv,
+  fetchPnpmDeps,
+
+  lato,
+  makeBinaryWrapper,
+  nodejs,
+  pnpm_10,
+  pnpmConfigHook,
+
+  # The login application is built from the same source at the same version
+  # as the API server, and uses the code generated there for @zitadel/proto.
+  zitadel,
+}:
+
+let
+  pnpm = pnpm_10;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "zitadel-login";
+  inherit (zitadel) version src;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  pnpmWorkspaces = [ "@zitadel/login..." ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    inherit pnpm;
+    fetcherVersion = 5;
+    hash = "sha256-3q3EV104Y6jeEQgl5IakJdLiv598ibOSRQB1uNktytk=";
+  };
+
+  patches = [
+    # next/font/google downloads Lato from fonts.googleapis.com during the
+    # build, which the sandbox does not allow. Use the same font from nixpkgs.
+    ./use-local-lato-font.patch
+  ];
+
+  postPatch = ''
+    install -Dm644 -t 'apps/login/src/app/(login)/fonts' \
+      ${lato}/share/fonts/lato/Lato-{Regular,Bold,Black}.ttf
+  '';
+
+  nativeBuildInputs = [
+    makeBinaryWrapper
+    nodejs
+    pnpm
+    pnpmConfigHook
+  ];
+
+  env = {
+    CI = true;
+    NEXT_TELEMETRY_DISABLED = "1";
+  };
+
+  # The "build" script of apps/login produces the standalone server in
+  # apps/login/.next/standalone, with the static files and the scripts from
+  # apps/login/scripts copied into it.
+  buildPhase = ''
+    runHook preBuild
+
+    cp -r ${zitadel.protobufGeneratedEs}/* packages/zitadel-proto/
+    chmod -R u+w packages/zitadel-proto
+
+    pnpm --filter @zitadel/client build
+    pnpm --filter @zitadel/login build
+
+    runHook postBuild
+  '';
+
+  # The standalone server expects to be started from its own root, as
+  # apps/login/Dockerfile does with "node apps/login/server.js".
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/zitadel-login
+    cp -r apps/login/.next/standalone/. $out/share/zitadel-login
+
+    # Next.js needs sharp only for its image optimizer, which the application
+    # does not use (no next/image). Remove it together with the prebuilt
+    # sharp and libvips binaries that pnpm installs for it.
+    rm -r $out/share/zitadel-login/node_modules/.pnpm/{sharp@*,@img+*}
+    find $out/share/zitadel-login/node_modules -xtype l -delete
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/zitadel-login \
+      --chdir $out/share/zitadel-login \
+      --add-flags apps/login/server.js \
+      --set-default NODE_ENV production
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Login application (Login V2) of the ZITADEL identity and access management platform";
+    homepage = "https://zitadel.com/";
+    downloadPage = "https://github.com/zitadel/zitadel/releases";
+    changelog = "https://github.com/zitadel/zitadel/releases/tag/v${finalAttrs.version}";
+    # apps/login and the packages it bundles are MIT-licensed (LICENSING.md)
+    license = lib.licenses.mit;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+    inherit (zitadel.meta) platforms;
+    maintainers = with lib.maintainers; [ fraggerfox ];
+    mainProgram = "zitadel-login";
+  };
+})
diff --git a/pkgs/by-name/zi/zitadel-login/use-local-lato-font.patch b/pkgs/by-name/zi/zitadel-login/use-local-lato-font.patch
new file mode 100644
index 000000000000..7252e2564a56
--- /dev/null
+++ b/pkgs/by-name/zi/zitadel-login/use-local-lato-font.patch
@@ -0,0 +1,23 @@
+--- a/apps/login/src/app/(login)/layout.tsx
++++ b/apps/login/src/app/(login)/layout.tsx
+@@ -12,13 +12,16 @@
+ import * as Tooltip from "@radix-ui/react-tooltip";
+ import type { Metadata } from "next";
+ import { getTranslations } from "next-intl/server";
+-import { Lato } from "next/font/google";
++import localFont from "next/font/local";
+ import { headers } from "next/headers";
+ import React, { Suspense } from "react";
+
+-const lato = Lato({
+-  weight: ["400", "700", "900"],
+-  subsets: ["latin"],
++const lato = localFont({
++  src: [
++    { path: "./fonts/Lato-Regular.ttf", weight: "400", style: "normal" },
++    { path: "./fonts/Lato-Bold.ttf", weight: "700", style: "normal" },
++    { path: "./fonts/Lato-Black.ttf", weight: "900", style: "normal" },
++  ],
+ });
+
+ export async function generateMetadata(): Promise<Metadata> {
